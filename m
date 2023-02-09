From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pegasus-frontend: init
Date: Thu, 09 Feb 2023 22:30:36 +0000
Message-ID: <215585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215585
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[pegasus frontend](https://pegasus-frontend.org/) is a frontend for your games and can be used to launch emulators.

I am trying to package it however I run into some issues with the build I have also started a discussion on [discourse](https://discourse.nixos.org/t/help-packaging-a-qt-application-pegasus-frontend/25296/3). It seems that qmake is trying to build translation files, I am not sure if this is normal or not.

Sandro pointed out that the files might need `+x`, but trying this just gives a new error as it is bash that tries to execute the file.

Last few lines when trying to build without parallel
```
/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/bin/rcc -name assets /build/source/assets/assets.qrc -o qrc_assets.cpp
g++ -c -pipe -O2 -std=gnu++11 -fno-rtti -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050C00 -DQT_NO_CAST_TO_ASCII -DQT_NO_PROCESS_COMBINED_ARGUMENT_START -DQT_NO_URL_CAST_FROM_STRING -DGIT_REVISION=\"02458df-dirty\" -DGIT_DATE=\"2023-02-04\" -DQT_NO_DYNAMIC_CAST -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_QUICK_LIB -DQT_MULTIMEDIA_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -DQT_GAMEPAD_LIB -DQT_GUI_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_NETWORK_LIB -DQT_SQL_LIB -DQT_CORE_LIB -I/build/source/src/app -I. -I/build/source/src -I/build/source/src/backend -I/build/source/thirdparty -I/nix/store/v242zcahhvsgpjd6cgd7l5zjpwqsn4vn-qtdeclarative-5.15.8-dev/include/QtQuick -I/nix/store/z5i15b1kgf3mnpblhi7c89vji2g5xg9q-qtmultimedia-5.15.8-dev/include/QtMultimedia -I/nix/store/w332d4dpwyvdcwvb8cqg6gwl7kj6wf8f-qtsvg-5.15.8-dev/include/QtSvg -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/include/QtWidgets -I/nix/store/i1j0z4fz9ral4hw7cx5815wmq6b3w29y-qtgamepad-5.15.8-dev/include/QtGamepad -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/include/QtGui -I/nix/store/v242zcahhvsgpjd6cgd7l5zjpwqsn4vn-qtdeclarative-5.15.8-dev/include/QtQmlModels -I/nix/store/v242zcahhvsgpjd6cgd7l5zjpwqsn4vn-qtdeclarative-5.15.8-dev/include/QtQml -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/include/QtNetwork -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/include/QtSql -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/include/QtCore -I. -I/nix/store/zq14zz2v9grw16wgyyjlb5qb17cwl5pk-libglvnd-1.5.0-dev/include -I/nix/store/dh8mszyl7j6hfbdmkx0bs4dlyy978np4-qtbase-5.15.8-dev/mkspecs/linux-g++ -o qrc_assets.o qrc_assets.cpp
/build/source/lang/pegasus_ko.ts -qm .qm/pegasus_ko.qm
make[2]: /build/source/lang/pegasus_ko.ts: Permission denied
make[2]: *** [Makefile:381: .qm/pegasus_ko.qm] Error 127
make[2]: Leaving directory '/build/source/build/src/app'
make[1]: *** [Makefile:50: sub-app-make_first] Error 2
make[1]: Leaving directory '/build/source/build/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
```
What is important from the logs is that it tries to execute the translation file
```
/build/source/lang/pegasus_ko.ts -qm .qm/pegasus_ko.qm
```
I would really appreciate some help

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215585
base-commit: 5e21661aedf8a54e73825c5c901930000e539c77
