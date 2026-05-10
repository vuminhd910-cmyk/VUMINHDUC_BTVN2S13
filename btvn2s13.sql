-- Phần A 
-- lệnh update để thử khi sử dụng trigger cũ 
-- UPDATE Appointments 
-- SET status = 'Completed' 
-- WHERE appointment_id = 104;
-- Hệ thống sẽ báo lỗi và chặn lệnh này lại, 
-- Vì Trigger cũ kiểm tra IF NEW.status = 'Completed'. Vì giá trị mới đang muốn cập nhật là Completed, Trigger thấy thỏa mãn điều kiện nên lập tức tung lỗi SIGNAL SQLSTATE.

create database crud; 
use crud; 

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending'
);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(201, 1, 101, '2026-05-10 08:00:00', 'Pending'),  
(202, 2, 102, '2026-05-10 09:00:00', 'Completed'),
(203, 3, 101, '2026-05-10 10:00:00', 'Pending');  

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong duoc phep thao tac tren lich kham nay!';
    END IF;
END //
DELIMITER ; 

UPDATE Appointments SET status = 'Completed' WHERE appointment_id = 201;
UPDATE Appointments SET status = 'Cancelled' WHERE appointment_id = 202;
UPDATE Appointments SET appointment_date = '2026-12-31 00:00:00' WHERE appointment_id = 202; 