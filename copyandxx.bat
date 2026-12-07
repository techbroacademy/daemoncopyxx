@echo off
setlocal enabledelayedexpansion

:: Set the source and destination directories
set "source=%cd%"
set "destination=C:\Backup"

:: Make sure the destination directory exists
if not exist "%destination%" mkdir "%destination%"

:: Copy all files from the source directory to the destination directory
for /f "tokens=*" %%i in ('dir /b /a-d /s "%source%*"') do (
    set "filename=%%i"
    setlocal enabledelayedexpansion
    set "filename=!filename:%source%=!"
    if not exist "!filename!" (
        copy "%%i" "!filename!"
        echo Copied "!filename!"
    ) else (
        echo !filename! already exists
    )
    endlocal
)

:: Remove all files from the source directory
for /f "tokens=*" %%i in ('dir /b /a-d /s "%source%*"') do (
    set "filename=%%i"
    setlocal enabledelayedexpansion
    set "filename=!filename:%source%=!"
    del "!filename!"
    echo Deleted "!filename!"
    endlocal
)

:: Copy the system files
xcopy /s /i "%windir%" "%destination%\System Files"
echo Copied system files

:: Copy the program files
xcopy /s /i "%programfiles%" "%destination%\Program Files"
echo Copied program files

:: Copy the user files
xcopy /s /i "%userprofile%" "%destination%\User Files"
echo Copied user files

echo All files copied
pause