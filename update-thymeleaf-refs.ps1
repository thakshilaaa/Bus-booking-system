$baseDir = "c:\Users\savir\Downloads\Bus-Booking_Scheduling-System-dev\Bus-Booking_Scheduling-System-dev"
$htmlFiles = Get-ChildItem -Path "$baseDir\src\main\resources\templates" -Recurse -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing file: $($file.FullName)"

    # Read file content
    $content = Get-Content -Path $file.FullName -Raw

    # Update CSS references
    $content = $content -replace 'href="../style.css"', 'th:href="@{/css/index/style.css}"'
    $content = $content -replace 'href="../../static/css/passenger.css"', 'th:href="@{/css/passenger.css}"'
    $content = $content -replace 'href="../css/passenger.css"', 'th:href="@{/css/passenger.css}"'
    $content = $content -replace 'href="../../css/passenger.css"', 'th:href="@{/css/passenger.css}"'
    $content = $content -replace 'href="../css/customersupport.css"', 'th:href="@{/css/customersupport.css}"'
    $content = $content -replace 'href="../css/driver.css"', 'th:href="@{/css/driver.css}"'
    $content = $content -replace 'href="../css/operations.css"', 'th:href="@{/css/operations.css}"'
    $content = $content -replace 'href="../css/ticketing.css"', 'th:href="@{/css/ticketing.css}"'
    $content = $content -replace 'href="../css/itsupport.css"', 'th:href="@{/css/itsupport.css}"'

    # Update JS references
    $content = $content -replace 'src="../script.js"', 'th:src="@{/css/index/script.js}"'
    $content = $content -replace 'src="../../static/js/script.js"', 'th:src="@{/css/index/script.js}"'
    $content = $content -replace 'src="../js/script.js"', 'th:src="@{/css/index/script.js}"'

    # Save changes back to file
    Set-Content -Path $file.FullName -Value $content

    Write-Host "Updated: $($file.FullName)"
}

Write-Host "All HTML files have been updated with Thymeleaf syntax for CSS and JS references."
