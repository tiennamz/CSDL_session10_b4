
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);


INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES 
    ('Paracetamol 500mg', 'BATCH_001', '2026-12-31', 500),
    ('Amoxicillin 250mg', 'BATCH_002', '2025-10-15', 200),
    ('Ibuprofen 400mg', 'BATCH_003', '2027-05-20', 350),
    ('Omeprazole 20mg', 'BATCH_004', '2026-08-10', 150),
    ('Vitamin C 1000mg', 'BATCH_005', '2027-11-30', 1000),
    ('Cetirizine 10mg', 'BATCH_006', '2026-01-15', 400),
    ('Metformin 500mg', 'BATCH_007', '2025-09-01', 600),
    ('Amlodipine 5mg', 'BATCH_008', '2027-03-12', 300),
    ('Aspirin 81mg', 'BATCH_009', '2026-07-25', 800),
    ('Losartan 50mg', 'BATCH_010', '2027-02-28', 250);

CREATE INDEX Pharmacy_Inventory_Drug_Name_IDX ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX Pharmacy_Inventory_Expiry_Date_IDX ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN ANALYZE SELECT Drug_Name, Batch_Number, Expiry_Date, Quantity
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Aspirin 81mg' AND Expiry_Date = '2026-07-25';

-- 2 inndex riêng biệt:
-- '-> Filter: (pharmacy_inventory.Expiry_Date = DATE\'2026-07-25\')  (cost=0.26 rows=0.1) (actual time=0.0414..0.0441 rows=1 loops=1)\n    -> Index lookup on Pharmacy_Inventory using Pharmacy_Inventory_Drug_Name_IDX (Drug_Name=\'Aspirin 81mg\')  (cost=0.26 rows=1) (actual time=0.0391..0.0417 rows=1 loops=1)\n'

CREATE INDEX Composite_Pharmacy_Inventory_IDX ON Pharmacy_Inventory(Drug_Name, Expiry_Date);
-- Composite Index
-- '-> Index lookup on Pharmacy_Inventory using Composite_Pharmacy_Inventory_IDX (Drug_Name=\'Aspirin 81mg\', Expiry_Date=DATE\'2026-07-25\')  (cost=0.35 rows=1) (actual time=0.0316..0.0334 rows=1 loops=1)\n'


-- phần 3:
	-- Giải thích hiện tượng Index bị "vô hiệu hóa" khi sử dụng LIKE '%keyword%'.
-- Vì B-Tree chỉ được sắp xếp dựa trên các ký tự bắt đầu, cấu trúc cây lúc này hoàn toàn vô nghĩa. Database không biết phải rẽ vào nhánh nào của cây B-Tree.
-- Cách duy nhất là đọc từng dòng một từ dòng đầu tiên đến dòng cuối cùng (500.000 dòng) để kiểm tra xem chuỗi đó có chứa chữ "keyword" hay không.

	-- Đề xuất giải pháp khắc phục để tối ưu tìm kiếm theo tên (Ví dụ: Full-text Search hoặc tối ưu lại cấu trúc LIKE).
-- thay vì tìm kiếm trong toàn bộ mà chỉ cho phép tìm kiếm bắt đầu bằng từ khóa. Thay đổi UI để người dùng hiểu họ đang tìm kiếm theo "Tiền tố". Sử dụng câu lệnh LIKE 'keyword%'




