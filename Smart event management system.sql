-- ============================================
-- PROJECT: HOSPITAL MANAGEMENT SYSTEM
-- DATABASE: MySQL 8.0
-- ============================================

CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

-- ============================================
-- 1. CREATE TABLES
-- ============================================

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(20),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    registration_date DATE,
    admission_date DATE,
    discharge_date DATE
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    experience_years INT
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status ENUM('Scheduled', 'Completed', 'Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    prescription TEXT,
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status ENUM('Paid', 'Pending', 'Cancelled'),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- ============================================
-- 2. INSERT SAMPLE DATA
-- ============================================

INSERT INTO Patients
(name, dob, gender, phone_number, email, address,
 registration_date, admission_date, discharge_date)
VALUES
('Rahul Sharma', '1995-04-12', 'Male', '9876543210',
 'rahul@gmail.com', 'Surat', '2026-01-10', '2026-01-11', '2026-01-15'),

('Priya Patel', '1998-08-20', 'Female', '9876543211',
 'priya@gmail.com', 'Ahmedabad', '2026-02-15', '2026-02-16', '2026-02-19'),

('Amit Shah', '1988-03-10', 'Male', '9876543212',
 'amit@gmail.com', 'Vadodara', '2026-03-20', '2026-03-21', '2026-03-25'),

('Neha Desai', '2000-11-05', 'Female', NULL,
 'neha@gmail.com', 'Surat', '2026-04-12', NULL, NULL),

('Karan Mehta', '1992-06-18', 'Male', '9876543214',
 'karan@gmail.com', 'Rajkot', '2026-05-01', NULL, NULL),

('Anjali Joshi', '1996-09-25', 'Female', '9876543215',
 'anjali@gmail.com', 'Surat', '2026-06-10', NULL, NULL);

INSERT INTO Doctors
(name, specialization, phone_number, email, available_days,
 consultation_fee, experience_years)
VALUES
('Dr. Raj Mehta', 'Cardiology', '9000000001',
 'raj@hospital.com', 'Monday, Wednesday', 1500, 18),

('Dr. Priya Shah', 'Neurology', '9000000002',
 'priya@hospital.com', 'Tuesday, Thursday', 1200, 10),

('Dr. Amit Patel', 'Dermatology', '9000000003',
 'amit@hospital.com', 'Monday, Friday', 900, 4),

('Dr. Neha Desai', 'Orthopedics', '9000000004',
 'neha@hospital.com', 'Wednesday, Saturday', 1800, 22);

INSERT INTO Departments (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Dermatology'),
('Orthopedics'),
('General Medicine');

INSERT INTO Doctor_Department (doctor_id, department_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

INSERT INTO Appointments
(patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, '2026-01-12', 'Completed'),
(2, 2, '2026-02-18', 'Completed'),
(3, 3, '2026-03-22', 'Completed'),
(4, 1, '2026-04-15', 'Scheduled'),
(5, 4, '2026-05-05', 'Completed'),
(1, 2, '2026-06-15', 'Scheduled'),
(2, 3, '2026-07-10', 'Cancelled'),
(3, 1, '2026-08-12', 'Completed');

INSERT INTO Medical_Records
(patient_id, doctor_id, diagnosis, prescription, treatment_date)
VALUES
(1, 1, 'Heart Checkup', 'Regular medicine', '2026-01-12'),
(1, 1, 'Blood Pressure', 'BP medicine', '2026-02-10'),
(1, 2, 'Headache', 'Pain relief medicine', '2026-03-15'),
(1, 2, 'Migraine', 'Migraine medicine', '2026-04-20'),
(1, 1, 'Heart Review', 'Regular checkup', '2026-05-15'),
(1, 1, 'Blood Test', 'Follow up', '2026-06-15'),
(2, 2, 'Neurological Check', 'Regular medicine', '2026-02-18'),
(2, 3, 'Skin Allergy', 'Skin cream', '2026-03-20'),
(3, 3, 'Skin Infection', 'Antibiotic cream', '2026-03-22'),
(4, 1, 'Heart Checkup', 'Regular medicine', '2026-04-15'),
(5, 4, 'Bone Pain', 'Pain relief medicine', '2026-05-05');

INSERT INTO Billing
(patient_id, appointment_id, amount, payment_status, payment_date)
VALUES
(1, 1, 1500, 'Paid', '2026-01-12'),
(2, 2, 1200, 'Paid', '2026-02-18'),
(3, 3, 900, 'Paid', '2026-03-22'),
(4, 4, 1500, 'Pending', NULL),
(5, 5, 1800, 'Paid', '2026-05-05'),
(1, 6, 1200, 'Pending', NULL),
(2, 7, 900, 'Cancelled', NULL),
(3, 8, 1500, 'Paid', '2026-08-12');

-- ============================================
-- 3. CRUD OPERATIONS
-- ============================================

-- INSERT a new patient
INSERT INTO Patients
(name, dob, gender, phone_number, email, address, registration_date)
VALUES
('Rohan Verma', '1999-05-10', 'Male', '9876500000',
 'rohan@gmail.com', 'Surat', CURDATE());

-- UPDATE patient address
UPDATE Patients
SET address = 'Mumbai'
WHERE patient_id = 6;

-- DELETE cancelled appointments older than 6 months
DELETE FROM Appointments
WHERE status = 'Cancelled'
AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- READ all patients
SELECT * FROM Patients;

-- READ all doctors
SELECT * FROM Doctors;

-- ============================================
-- 4. WHERE, HAVING AND LIMIT
-- ============================================

-- Patients registered in the last year
SELECT *
FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Top 5 highest-paying patients
SELECT p.patient_id, p.name, SUM(b.amount) AS total_amount
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_amount DESC
LIMIT 5;

-- Doctors charging more than 1000
SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

-- ============================================
-- 5. AND, OR, NOT OPERATORS
-- ============================================

-- Scheduled appointments for doctor 3
SELECT *
FROM Appointments
WHERE status = 'Scheduled' AND doctor_id = 3;

-- Doctors specializing in Cardiology or Neurology
SELECT *
FROM Doctors
WHERE specialization = 'Cardiology'
OR specialization = 'Neurology';

-- Patients who have NOT visited in the past year
SELECT *
FROM Patients p
WHERE NOT EXISTS (
    SELECT 1
    FROM Appointments a
    WHERE a.patient_id = p.patient_id
    AND a.appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    AND a.status = 'Completed'
);

-- ============================================
-- 6. ORDER BY AND GROUP BY
-- ============================================

-- Doctors sorted by specialization
SELECT *
FROM Doctors
ORDER BY specialization ASC;

-- Number of patients assigned to each doctor
SELECT d.doctor_id, d.name,
COUNT(DISTINCT a.patient_id) AS total_patients
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

-- Total revenue generated per department
SELECT dep.department_name,
SUM(b.amount) AS total_revenue
FROM Departments dep
JOIN Doctor_Department dd
ON dep.department_id = dd.department_id
JOIN Doctors d ON dd.doctor_id = d.doctor_id
JOIN Appointments a ON d.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY dep.department_id, dep.department_name;

-- ============================================
-- 7. AGGREGATE FUNCTIONS
-- ============================================

-- Total revenue collected
SELECT SUM(amount) AS total_revenue
FROM Billing
WHERE payment_status = 'Paid';

-- Most visited doctor
SELECT d.doctor_id, d.name,
COUNT(a.appointment_id) AS total_visits
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.name
ORDER BY total_visits DESC
LIMIT 1;

-- Average consultation fee
SELECT AVG(consultation_fee) AS average_fee
FROM Doctors;

-- Other aggregate functions
SELECT
COUNT(*) AS total_doctors,
MAX(consultation_fee) AS highest_fee,
MIN(consultation_fee) AS lowest_fee,
AVG(consultation_fee) AS average_fee
FROM Doctors;

-- ============================================
-- 8. PRIMARY KEY AND FOREIGN KEY RELATIONSHIPS
-- ============================================

-- Medical records linked with correct patients and doctors
SELECT
mr.record_id,
p.name AS patient_name,
d.name AS doctor_name,
mr.diagnosis,
mr.treatment_date
FROM Medical_Records mr
JOIN Patients p ON mr.patient_id = p.patient_id
JOIN Doctors d ON mr.doctor_id = d.doctor_id;

-- Invoices linked with appointments
SELECT
b.invoice_id,
p.name AS patient_name,
a.appointment_date,
b.amount,
b.payment_status
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
JOIN Appointments a ON b.appointment_id = a.appointment_id;

-- ============================================
-- 9. JOINS
-- ============================================

-- INNER JOIN: Doctors with department names
SELECT
d.name AS doctor_name,
d.specialization,
dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd
ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dep
ON dd.department_id = dep.department_id;

-- LEFT JOIN: All patients and completed appointments
SELECT
p.name,
a.appointment_id,
a.appointment_date,
a.status
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id
AND a.status = 'Completed';

-- RIGHT JOIN: Appointments having no payment record
SELECT
a.appointment_id,
a.patient_id,
b.invoice_id
FROM Billing b
RIGHT JOIN Appointments a
ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL;

-- FULL OUTER JOIN simulation in MySQL
SELECT
p.patient_id,
p.name,
a.appointment_id,
a.status
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id

UNION

SELECT
p.patient_id,
p.name,
a.appointment_id,
a.status
FROM Patients p
RIGHT JOIN Appointments a
ON p.patient_id = a.patient_id;

-- Patients who have never booked an appointment
SELECT p.*
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- ============================================
-- 10. SUBQUERIES
-- ============================================

-- Doctors who have handled more than 50 patients
SELECT d.*
FROM Doctors d
WHERE (
    SELECT COUNT(DISTINCT a.patient_id)
    FROM Appointments a
    WHERE a.doctor_id = d.doctor_id
) > 50;

-- Patient who has spent the most on treatments
SELECT p.patient_id, p.name,
SUM(b.amount) AS total_spent
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.name
HAVING SUM(b.amount) = (
    SELECT MAX(total_amount)
    FROM (
        SELECT SUM(amount) AS total_amount
        FROM Billing
        GROUP BY patient_id
    ) AS patient_totals
);

-- Appointments where doctor specializes in Dermatology
SELECT *
FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

-- ============================================
-- 11. DATE AND TIME FUNCTIONS
-- ============================================

-- Count appointments per month
SELECT
MONTH(appointment_date) AS appointment_month,
COUNT(*) AS total_appointments
FROM Appointments
GROUP BY MONTH(appointment_date)
ORDER BY appointment_month;

-- Hospital stay duration in days
SELECT
patient_id,
name,
admission_date,
discharge_date,
DATEDIFF(discharge_date, admission_date) AS stay_days
FROM Patients
WHERE admission_date IS NOT NULL
AND discharge_date IS NOT NULL;

-- Format treatment date as DD-MM-YYYY
SELECT
record_id,
DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_date
FROM Medical_Records;

-- ============================================
-- 12. STRING FUNCTIONS
-- ============================================

-- Convert patient names to uppercase
SELECT UPPER(name) AS patient_name
FROM Patients;

-- Remove extra spaces from doctor names
SELECT TRIM(name) AS doctor_name
FROM Doctors;

-- Replace missing phone numbers
SELECT
name,
COALESCE(phone_number, 'Not Available') AS phone_number
FROM Patients;

-- ============================================
-- 13. WINDOW FUNCTIONS
-- ============================================

-- Rank doctors by number of patients treated
SELECT
d.name,
COUNT(DISTINCT a.patient_id) AS total_patients,
RANK() OVER (
    ORDER BY COUNT(DISTINCT a.patient_id) DESC
) AS doctor_rank
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
AND a.status = 'Completed'
GROUP BY d.doctor_id, d.name;

-- Cumulative revenue per month
SELECT
monthly_revenue,
month_name,
SUM(monthly_revenue) OVER (
    ORDER BY month_name
) AS cumulative_revenue
FROM (
    SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS month_name,
    SUM(amount) AS monthly_revenue
    FROM Billing
    WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
) AS monthly_data;

-- Running total of appointments
SELECT
appointment_id,
appointment_date,
COUNT(*) OVER (
    ORDER BY appointment_date, appointment_id
) AS running_total
FROM Appointments;

-- ============================================
-- 14. CASE EXPRESSIONS
-- ============================================

-- Patient risk level based on medical records
SELECT
p.patient_id,
p.name,
COUNT(mr.record_id) AS total_records,
CASE
    WHEN COUNT(mr.record_id) > 5 THEN 'High'
    WHEN COUNT(mr.record_id) BETWEEN 3 AND 5 THEN 'Medium'
    ELSE 'Low'
END AS patient_risk_level
FROM Patients p
LEFT JOIN Medical_Records mr
ON p.patient_id = mr.patient_id
GROUP BY p.patient_id, p.name;

-- Doctor experience category
SELECT
doctor_id,
name,
experience_years,
CASE
    WHEN experience_years > 15 THEN 'Senior'
    WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
    ELSE 'Junior'
END AS experience_category
FROM Doctors;

-- ============================================
-- END OF PROJECT
-- ============================================