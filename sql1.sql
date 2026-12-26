USE project_medical_data_history;

select first_name,last_name,gender
from patients
where gender="M";

select first_name,last_name
from patients
where allergies is null;

select * from patients where first_name like	'c%';

select first_name,last_name
from patients
where weight between 100 and 120;

SET SQL_SAFE_UPDATES = 0;

SELECT first_name, last_name,
       IFNULL(allergies, 'NKA') AS allergies
FROM patients;

select concat(first_name, ' ' ,last_name) As full_name
from patients;

select p.first_name,p.last_name,pn.province_name
from patients p
INNER JOIN province_names pn
    ON p.province_id = pn.province_id;
    
select count(*) as total_patients
from patients
where year(birth_date)=2010;

SELECT first_name, last_name, height
FROM patients
WHERE height = (SELECT MAX(height) FROM patients);

SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

SELECT COUNT(*) AS total_admissions
FROM admissions;

SELECT *
FROM admissions
WHERE admission_date = discharge_date;

SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

SELECT first_name, last_name,birth_date
from patients
where height >'160' and weight >'70';

SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;

SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%s'
  AND CHAR_LENGTH(first_name) >= 6;
  
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

SELECT first_name
FROM patients
ORDER BY CHAR_LENGTH(first_name), first_name;

SELECT SUM(gender = 'M') AS male_count,
       SUM(gender = 'F') AS female_count
FROM patients;

SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

SELECT first_name, last_name, 'Patient' AS role
FROM patients
UNION ALL
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;

SELECT allergies, COUNT(*) AS total
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total DESC

