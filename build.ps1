# Builds dist/FLCL_File_Organizer.exe. Used by the release workflow and for local builds.
$ErrorActionPreference = "Stop"
python -m pip install --quiet pyinstaller
python -m PyInstaller --noconfirm --clean `
    --name "FLCL_File_Organizer" --onefile --windowed `
    --icon "assets/icon.ico" `
    --add-data "assets;assets" --add-data "config.json;." `
    --collect-all customtkinter --collect-all tkinterdnd2 `
    app.py
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
