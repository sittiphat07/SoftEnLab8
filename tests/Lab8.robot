*** Settings ***
Library          SeleniumLibrary
Documentation    Lab 8: Automated Testing with Jenkins and Robot Framework
Test Teardown    Close Browser

*** Variables ***
${URL}           https://computing.kku.ac.th
${BROWSER}       Chrome

*** Test Cases ***
Verify KKU Computing Website
    [Documentation]    ทดสอบการเปิดเว็บไซต์วิทยาลัยการคอมพิวเตอร์ มข.
    Open Browser To Website
    Page Should Contain    College of Computing
    Capture Page Screenshot

*** Keywords ***
Open Browser To Website
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    # เพิ่ม Arguments สำหรับรันใน Docker/Server
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Call Method    ${chrome_options}    add_argument    --headless
    
    # คำสั่งสร้าง Webdriver พร้อม Options
    Create Webdriver    ${BROWSER}    options=${chrome_options}
    Set Window Size     1920    1080
    Go To               ${URL}