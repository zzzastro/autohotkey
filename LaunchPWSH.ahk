+#x::
{
    path := A_Desktop

    if WinActive("ahk_class CabinetWClass")
    {
        hwnd := WinActive("A")
        clipSaved := ClipboardAll()
        A_Clipboard := ""

        Send "!d"
        Sleep 8
        Send "^c"

        if ClipWait(0.08)
        {
            p := Trim(A_Clipboard)
            if RegExMatch(p, "^[A-Za-z]:\\") && DirExist(p)
                path := p
        }

        A_Clipboard := clipSaved
        WinActivate hwnd
    }

    Run Format('pwsh.exe -NoExit -WorkingDirectory "{1}"', path), , "Max"
}