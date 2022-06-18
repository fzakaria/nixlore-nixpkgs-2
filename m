From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Sat, 18 Jun 2022 18:02:19 +0000
Message-ID: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description of changes**

use latest patch release of qt

https://www.qt.io/blog/qt-6.3.1-released

> 15919c5bda QBuffer: fix writing more than two GiB of data
Fixed silent data truncation when writing more than two GiB at once on
64-bit platforms.

> 4f45c0c5d8 QTextStream: fix streaming of char16_t's
Added op<<(char16_t).

> c00b8652b5 Fix int/qsizetype mismatches in qstring.h
Fixed result truncation mod INT_MAX in fromStdSstring(),
fromStdU16string(), fromStdU32string(), and fromStdWstring().

...

**upstream issues**

patches for jobclient support were sent to ...

* qtwebengine https://bugreports.qt.io/browse/QTBUG-95176
  * probably qt will delegate to chromium
* chromium https://groups.google.com/a/chromium.org/g/chromium-discuss (marked as spam?)
* gn https://groups.google.com/a/chromium.org/g/gn-dev/c/qKtD0TDl00c (marked as spam?)
* devtools-frontend https://groups.google.com/a/chromium.org/g/devtools-reviews/c/TJchABRWq1g (marked as spam?)
* jest-worker https://github.com/facebook/jest/pull/12968

**Child packages**

tdesktop 3.7.3 throws build error &rarr; update to pre-release 3.7.6
tdesktop 3.7.6 throws build error &rarr; update tdesktop.tg_owt ([upstream issue](https://github.com/telegramdesktop/tdesktop/issues/24637))

**Review**

> $ nixpkgs-review pr 178171
>
> 41 packages updated:
> cutemaze fcitx5-chinese-addons fcitx5-configtool fcitx5-qt fcitx5-qt fcitx5-qt fcitx5-unikey fcitx5-with-addons qt6.qt3d (6.3.0 → 6.3.1) qt6.qt5compat (6.3.0 → 6.3.1) qt6.qtbase (6.3.0 → 6.3.1) qt6.qtcharts (6.3.0 → 6.3.1) qt6.qtconnectivity (6.3.0 → 6.3.1) qt6.qtdatavis3d (6.3.0 → 6.3.1) qt6.qtdeclarative (6.3.0 → 6.3.1) qt6.qtdoc (6.3.0 → 6.3.1) qt6.qtimageformats (6.3.0 → 6.3.1) qt6.qtlanguageserver (6.3.0 → 6.3.1) qt6.qtlottie (6.3.0 → 6.3.1) qt6.qtmultimedia (6.3.0 → 6.3.1) qt6.qtnetworkauth (6.3.0 → 6.3.1) qt6.qtpositioning (6.3.0 → 6.3.1) qt6.qtquick3d (6.3.0 → 6.3.1) qt6.qtquicktimeline (6.3.0 → 6.3.1) qt6.qtremoteobjects (6.3.0 → 6.3.1) qt6.qtscxml (6.3.0 → 6.3.1) qt6.qtsensors (6.3.0 → 6.3.1) qt6.qtserialbus (6.3.0 → 6.3.1) qt6.qtserialport (6.3.0 → 6.3.1) qt6.qtshadertools (6.3.0 → 6.3.1) qt6.qtsvg (6.3.0 → 6.3.1) qt6.qttools (6.3.0 → 6.3.1) qt6.qttranslations (6.3.0 → 6.3.1) qt6.qtvirtualkeyboard (6.3.0 → 6.3.1) qt6.qtwayland (6.3.0 → 6.3.1) qt6.qtwebchannel (6.3.0 → 6.3.1) qt6.qtwebengine (6.3.0 → 6.3.1) qt6.qtwebsockets (6.3.0 → 6.3.1) qt6.qtwebview (6.3.0 → 6.3.1) quazip tdesktop (3.7.3 → 3.7.6)
>
> 2 packages marked as broken and skipped:
> libsForQt512.fcitx5-qt libsForQt514.fcitx5-qt
>
> 2 packages failed to build:
> qt6.qtwebengine qt6.qtwebview
>
> 37 packages built:
> cutemaze fcitx5-chinese-addons fcitx5-configtool fcitx5-unikey fcitx5-with-addons libsForQt5.fcitx5-qt qt6.qt3d qt6.qt5compat qt6.qtbase qt6.qtcharts qt6.qtconnectivity qt6.qtdatavis3d qt6.qtdeclarative qt6.qtdoc qt6.qtimageformats qt6.qtlanguageserver qt6.qtlottie qt6.qtmultimedia qt6.qtnetworkauth qt6.qtpositioning qt6.qtquick3d qt6.qtquicktimeline qt6.qtremoteobjects qt6.qtscxml qt6.qtsensors qt6.qtserialbus qt6.qtserialport qt6.qtshadertools qt6.qtsvg qt6.qttools qt6.qttranslations qt6.qtvirtualkeyboard qt6.qtwayland qt6.qtwebchannel qt6.qtwebsockets qt6Packages.quazip tdesktop

**Things done**

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178171
base-commit: 71a4f0dc3d80ba76f437c888c1c3d59f1df98163
