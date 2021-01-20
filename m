From: "dcbaker" <dcbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5Full package only links some .so files into it's lib dir (notably qtbase is missing)
Date: Wed, 20 Jan 2021 18:26:04 +0000
Message-ID: <110199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110199
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5Full has its own libdir, and symlinks a number of the qt libraries into it:
```console
lrwxrwxrwx 1 root root 97 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5VirtualKeyboard.so -> /nix/store/gavrvca4hraapqqijyq6kavd5zla4lpa-qtvirtualkeyboard-5.15.2/lib/libQt5VirtualKeyboard.so
lrwxrwxrwx 1 root root 94 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5WebKitWidgets.so -> /nix/store/mh5r2w8ppbabfy92hhi5h3bz0120dcvi-qtwebkit-5.212.0-alpha4/lib/libQt5WebKitWidgets.so
lrwxrwxrwx 1 root root 89 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5XmlPatterns.so -> /nix/store/jfil42jhj2hdbphi8h1kn6bb5yp6ah69-qtxmlpatterns-5.15.2/lib/libQt5XmlPatterns.so
lrwxrwxrwx 1 root root 87 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5SerialPort.so -> /nix/store/jyi97pf0mspjgjp1x7gn2nbgqacf28zr-qtserialport-5.15.2/lib/libQt5SerialPort.so
lrwxrwxrwx 1 root root 87 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5WebKit.so -> /nix/store/mh5r2w8ppbabfy92hhi5h3bz0120dcvi-qtwebkit-5.212.0-alpha4/lib/libQt5WebKit.so
lrwxrwxrwx 1 root root 85 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5X11Extras.so -> /nix/store/7r4q5hyv1bwbm3qxq0f1z8prflgblmsl-qtx11extras-5.15.2/lib/libQt5X11Extras.so
lrwxrwxrwx 1 root root 84 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5ScriptTools.so -> /nix/store/3y626pld5l7nfd65fh2v1n2ph1n763l8-qtscript-5.15.2/lib/libQt5ScriptTools.so
lrwxrwxrwx 1 root root 79 Dec 31  1969 /nix/store/3lxipipx720gs0p2k9jj3xm91jflg0pc-qt-full-5.15.2/lib/libQt5Script.so -> /nix/store/3y626pld5l7nfd65fh2v1n2ph1n763l8-qtscript-5.15.2/lib/libQt5Script.so
```

However, it doesn't link all of them, notably missing is `qtbase` which has such useful libraries as `Qt5Core.so`. This is particularly problematic for the meson build system, as we have a qt discover mechanism that uses qmake (in addition to pkg-config). The way qmake is set up in nixos it looks for libraries in the qt-full lib dir, without all of the qt libraries linked into the qt-full libdir this fails.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110199
