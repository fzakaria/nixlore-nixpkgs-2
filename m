From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 10:34:18 +0000
Message-ID: <214943.c1420551540@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1420551540
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: works now
```
nix-build . -A qt6.examples.qtbase.i18n
```
example app build breaks
```
nix-build . -A qt6.examples.qtbase.i18n

In file included from languagechooser.cpp:4:
languagechooser.h:7:10: fatal error: QDialog: No such file or directory
    7 | #include <QDialog>
      |          ^~~~~~~~~
```
```
nix-build . -A qMasterPassword

In file included from src/edit_site_widget.cpp:15:
include/edit_site_widget.h:18:10: fatal error: QDialog: No such file or directory
   18 | #include <QDialog>
      |          ^~~~~~~~~
```
error in qtbase

> grep: /nix/store/f68r6rsvj4xz039fdyk3szi6d9lv1bwl-qtbase-6.4.2-dev/mkspecs/features/win32/windeployqt.prf: No such file or directory
