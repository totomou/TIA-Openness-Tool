@echo off
rem Lance TIA Openness Tool depuis le dossier partage (dossiers partages VMware), sans git ni GitHub.
rem Le depot est recopie dans %LOCALAPPDATA%\TiaOpennessTool-partage a chaque lancement :
rem l'outil tourne sur une copie locale, on peut donc modifier les fichiers sur l'hote pendant qu'il tourne.
rem A lancer depuis le partage, par ex. Z:\Claude\TIA-Openness-Tool\tools\Lancer-Partage.bat
setlocal
set "SRC=%~dp0.."
set "DEST=%LOCALAPPDATA%\TiaOpennessTool-partage"

if not exist "%SRC%\scripts\TIA-Openness-Tool.ps1" (
    echo.
    echo   ECHEC : scripts\TIA-Openness-Tool.ps1 introuvable a cote de ce fichier.
    echo   Lancez ce .bat depuis le dossier tools du depot partage.
    pause
    exit /b 1
)

echo.
echo   TIA Openness Tool - copie depuis le partage
echo   Source : %SRC%
echo.

rem /MIR : copie a l'identique (supprime aussi les fichiers retires de la source)
robocopy "%SRC%" "%DEST%" /MIR /XD .git .github wrapper /NFL /NDL /NJH /NJS /NP /R:2 /W:1 >nul
if %ERRORLEVEL% GEQ 8 (
    echo   ECHEC : copie impossible depuis le partage ^(robocopy code %ERRORLEVEL%^).
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -LiteralPath '%DEST%' -Recurse -File | Unblock-File"

echo   Lancement de l'outil...
start "" powershell -NoProfile -Sta -ExecutionPolicy Bypass -File "%DEST%\scripts\TIA-Openness-Tool.ps1"
endlocal