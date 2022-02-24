From: "TripleK2004" <TripleK2004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File picker issue while running appimages with appimage-run
Date: Thu, 24 Feb 2022 13:26:19 +0000
Message-ID: <161658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161658
X-GitHub-Login: TripleK2004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While running appimages with appimage-run when some file has to be imported usually file pickers are used, which is related to gsettings-desktop-schemas package (i have it installed) , but exits with an error

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download an app image like a browser
2. Press ctrl+o

### Expected behavior
File picker should open up

### Additional context
I tried using appimageTools with profile
      profile = ''
        export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
      '';
it does open but when clicked or resized exits with 
```console
The error was 'BadShmSeg (invalid shared segment parameter)'.
  (Details: serial 1299 error_code 128 request_code 130 (MIT-SHM) minor_code 3)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

### Console log
```console
LibreWolf.x86_64.AppImage installed in /home/triplek/.cache/appimage-run/936079d96234fa9164d784007cf268c2a751872a39b5a39b677f3d50cdf995ed
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.28567) [GFX1-]: glxtest: libpci missing
ATTENTION: default value of option mesa_glthread overridden by environment.
ATTENTION: default value of option mesa_glthread overridden by environment.
ATTENTION: default value of option mesa_glthread overridden by environment.
ATTENTION: default value of option mesa_glthread overridden by environment.
JavaScript error: resource://gre/modules/XULStore.jsm, line 66: Error: Can't find profile directory.

(librewolf:16732): GLib-GIO-ERROR **: 13:16:44.103: No GSettings schemas are installed on the system
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
/tmp/nix-shell-16705-0/rc: line 1: 16730 Trace/breakpoint trap   (core dumped) appimage-run ./LibreWolf.x86_64.AppImage
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161658
