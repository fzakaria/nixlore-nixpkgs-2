From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 14:44:31 +0000
Message-ID: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closed in favor of #169296

#### Motivation for this change

add latest version of qt, compile from source

#### Status

all builds are passing
libraries are usable in cmake projects
qmake support is not implemented, but has low priority (qmake is deprecated, qmake2cmake)

estimated build times on 4x2.4GHz
```
 80 min qtdeclarative
 40 min qtbase
 20 min qtwayland
720 min qtwebengine = 12 hours, similar to chromium

 [todo] pyside - takes surprisingly long
        C++ is heavy to parse, maybe caching could be better -> upstream issue
```
#### build
```
cd path/to/nixpkgs
time nix-build . -A qt6.qtbase --keep-failed 2>&1 | tee qt6.qtbase.$(date +%s).log
ls -d /nix/store/*-qtbase-6.2.?{,-{dev,bin}}
```
#### qt6 apps

https://github.com/milahu/awesome-qt6

#### contributing

feel free to help me with this beast ...

common problems (and solutions) with packaging qt6 for nixos: [packaging-qt6.md](https://github.com/milahu/nixpkgs/blob/qt-6-init/pkgs/development/libraries/qt-6/packaging-qt6.md)

#### related

* based on [the code for qt5](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/qt-5/5.15)
* closes #108008
* gentoo https://github.com/gentoo/qt/pull/224
* arch linux https://archlinux.org/groups/x86_64/qt6/
* alpine linux https://gitlab.alpinelinux.org/alpine/aports/-/find_file/master

#### todo

* [ ] fix cycle error in qtvirtualkeyboard between $bin and $out (low priority)
  * `qtvirtualkeyboard` is currently disabled in `qt-6/6.2/default.nix`
* [ ] dynamic qt.conf for qmake. this was partly implemented for qt5 in [pkgs/development/libraries/qt-5/qt-env.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/qt-env.nix#L13). ideally, qt.conf should be derived from buildInputs
  * low priority, because  qmake is deprecated in favor of cmake. we also have a conerter tool, `cmake2qmake` (in old versions this was called `pro2cmake.py`)
  * [ ] where is `cmake2qmake` currently? qtbase? qtbase.dev?
  * [ ] is this documented in the qt-6/*.md files?
* [x] libraries are usable in cmake projects. tested by compiling `qimgv` with qt6. qimgv needs qtbase, qtdeclarative, qtsvg
* [ ] move non-qt6 changes to separate PRs? (low priority)
   * [ ] qt6ct
   * [ ] qarma
   * [ ] qimgv
   * [ ] strawberry
   * [x] fetch-kde-qt.sh #148121
   * [ ] openvg: shivavg, monkvg, amanithvg, ... (low priority)
   * [ ] openvg-headers (low priority)
   * [x] fix ninja line-clearing: `export TERM=dumb`
     * already fixed in #149810
* [ ] switch apps to qt6
  * [x] qarma (gui dialogs generator)
  * [x] qimgv (image viewer)
  * [x] strawberry (music player)
  * [x] tdesktop (telegram desktop), done in https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101495882
  * more apps ...?
* [ ] fix pending reviews (thanks sandro)
* [ ] squash all commits for qt6
* [ ] fix sqlite in qtbase? -> strawberry config: `CMake Warning at CMakeLists.txt:536 (message): The Qt sqlite driver test failed.`
* [x] pyside6 = qt6 bindings for python
  * [ ] fix `cmake/PySideHelpers.cmake` to detect qt modules in `QT_ADDITIONAL_PACKAGES_PREFIX_PATH`, which is set in `qtModule.nix` setupHook
* [ ] pyqt6 = qt6 bindings for python
  * last i checked, pyqt5 was bundled with qt *.so files. ideally link to qt packages
  * pyqt is a 3rd party library -> low priority
* [ ] qtbase tests and examples. how to build these? configureFlags or cmakeFlags? where are the tests? how to run the tests?
* [x] build all modules from srcs.nix (maybe some are missing)
  * all except qtvirtualkeyboard -> cycle error
* [x] in wrapQtAppsHook, set `QML2_IMPORT_PATH` for qml apps (qtdeclarative)
  * already done in `pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh`
* [ ] update readme.md for qt6
* [ ] remove review code like qimgv-qt6
* [ ] patch-cmake-files.sh
   * [ ] should run before configurePhase &rarr; throw early on error
   * [x] add unit test
* [ ] update to latest qt version. currently 6.3.0 see https://download.qt.io/official_releases/qt/
  * [x] done in https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101495882
    * [ ] qtwebengine 6.3.0
* [ ] update readme
  * [ ] maybe move readme to /docs/language-frameworks
* [ ] add version bools `qtbase.isQt6` and `qtbase.isQt5` etc
* [ ] fix `QT_PLUGIN_PATH`, see https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101521629

#### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141883
base-commit: d98df605959b017d6e055bb19e56052d64ee299f
