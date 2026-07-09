USE Netflix;
GO

CREATE TABLE netflix_titles
(
    show_id VARCHAR(20),
    type VARCHAR(20),
    title VARCHAR(300),
    director VARCHAR(MAX),
    cast VARCHAR(MAX),
    country VARCHAR(MAX),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in VARCHAR(MAX),
    description VARCHAR(MAX)
);

SELECT *
FROM netflix;

SELECT COUNT(*) AS Total_Records
FROM netflix;

SELECT TOP 10 *
FROM netflix;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'netflix';

SELECT
    SUM(CASE WHEN director IS NULL THEN 1 ELSE 0 END) AS Missing_Director,
    SUM(CASE WHEN cast IS NULL THEN 1 ELSE 0 END) AS Missing_Cast,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS Missing_Country,
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS Missing_Rating
FROM netflix;



WITH CTE AS
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY title, type
               ORDER BY show_id
           ) AS rn
    FROM netflix
)
SELECT *
FROM CTE
WHERE rn > 1;


ALTER TABLE netflix
ADD Added_Date DATE;

UPDATE netflix
SET Added_Date = TRY_CONVERT(DATE, date_added);

SELECT TOP 10
    title,
    date_added,
    Added_Date
FROM netflix;

SELECT
    type,
    COUNT(*) AS Total
FROM netflix
GROUP BY type;


SELECT TOP 10
    country,
    COUNT(*) AS Total
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY Total DESC;

SELECT TOP 10
    director,
    COUNT(*) AS Total
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY Total DESC;

SELECT
    rating,
    COUNT(*) AS Total
FROM netflix
GROUP BY rating
ORDER BY Total DESC;

SELECT
    release_year,
    COUNT(*) AS Total
FROM netflix
GROUP BY release_year
ORDER BY release_year;

SELECT
    TRIM(value) AS Genre,
    COUNT(*) AS Total
FROM netflix
CROSS APPLY STRING_SPLIT(listed_in, ',')
GROUP BY TRIM(value)
ORDER BY Total DESC;

