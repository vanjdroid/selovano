@echo off
title Publish Selovano
cd /d "%~dp0"

rem After the GitHub repository is renamed, point this folder at the new name.
set "GIT_TERMINAL_PROMPT=0"
git ls-remote https://github.com/vanjdroid/selovano.git >nul 2>&1
if not errorlevel 1 git remote set-url origin https://github.com/vanjdroid/selovano.git
set "GIT_TERMINAL_PROMPT="

echo ==========================================
echo   Publish Selovano to the website
echo ==========================================
echo.
echo Files that changed:
git status --short
echo.

set "msg="
set /p msg="Describe the change (or just press Enter): "
if "%msg%"=="" set "msg=Update %date% %time:~0,5%"

git add .
git commit -m "%msg%"
if errorlevel 1 (
  echo.
  echo Nothing new to publish, or the commit failed.
  echo.
  pause
  exit /b
)

echo.
echo Getting any changes made on the GitHub website first...
git pull --rebase --autostash
if errorlevel 1 (
  echo.
  echo Could not combine with the changes on GitHub. Nothing was published.
  echo Copy the message above and send it to Claude.
  echo.
  pause
  exit /b
)

git push
if errorlevel 1 (
  echo.
  echo PUSH FAILED. The website did NOT update. Read the message above.
) else (
  echo.
  echo Done! The site updates in about 1-2 minutes:
  echo https://vanjdroid.github.io/selovano/
)
echo.
pause
