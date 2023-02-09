From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] faust: replace qt4 with qt5
Date: Thu, 09 Feb 2023 19:52:22 +0000
Message-ID: <215561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Replaces https://github.com/NixOS/nixpkgs/pull/180387
See also https://github.com/NixOS/nixpkgs/pull/174634:  "qt4: remove"

To test:

Create a simple faust program:
```bash
echo "process = _,_; " >> tst.dsp
```
Compile and run it.  This needs access to an alsa sound card, so you need to have either pipewire running or you need bare alsa, iow you need to stop pulse for a moment.
```bash
faust2alqt tst.dsp && ./tst
```
This one needs either pipewire or jack to be running:
```bash
faust2jaqt tst.dsp && ./tst
```
The third script; ``faust2lv2``, works too, but not fully.
It produces a plugin, to be loaded inside another program (usually a daw).
This plugin can be compiled either without a GUI, which is the default and works fine, or with a QT GUI.
The plugin with a GUI works as well, but only if you "manually wrap" the calling program, like so:
```bash
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}

QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/imd975l7lpqx4y9479yn6bp7vgkgzmzn-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins'':'/':'}
QT_PLUGIN_PATH='/nix/store/imd975l7lpqx4y9479yn6bp7vgkgzmzn-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/0y0y7sqakvbi4k15ji4q17czbq652jl6-qtsvg-5.15.8-bin/lib/qt-5.15.8/plugins'':'/':'}
QT_PLUGIN_PATH='/nix/store/0y0y7sqakvbi4k15ji4q17czbq652jl6-qtsvg-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/jldpa244glc8y66lz77kyz6xk349bciv-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/plugins'':'/':'}
QT_PLUGIN_PATH='/nix/store/jldpa244glc8y66lz77kyz6xk349bciv-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/jldpa244glc8y66lz77kyz6xk349bciv-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/qml'':'/':'}
QML2_IMPORT_PATH='/nix/store/jldpa244glc8y66lz77kyz6xk349bciv-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/qml'$QML2_IMPORT_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/6vk5p8x3kars7v9siimmqmcsiw0vvlbc-qtquickcontrols-5.15.8/lib/qt-5.15.8/qml'':'/':'}
QML2_IMPORT_PATH='/nix/store/6vk5p8x3kars7v9siimmqmcsiw0vvlbc-qtquickcontrols-5.15.8/lib/qt-5.15.8/qml'$QML2_IMPORT_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/ba6wycyx4kh690iiwifppdfi2qbii2ks-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins'':'/':'}
QT_PLUGIN_PATH='/nix/store/ba6wycyx4kh690iiwifppdfi2qbii2ks-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/ba6wycyx4kh690iiwifppdfi2qbii2ks-qtwayland-5.15.8-bin/lib/qt-5.15.8/qml'':'/':'}
QML2_IMPORT_PATH='/nix/store/ba6wycyx4kh690iiwifppdfi2qbii2ks-qtwayland-5.15.8-bin/lib/qt-5.15.8/qml'$QML2_IMPORT_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
exec -a "$0" $the_calling_program
```
Any ideas on how to make this work without the manual wrapping?
@ajs124 @pmahoney Wanna take a look? Thanks!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/215561
base-commit: 287f80473e226cb184e55a4fbe09c29d01752aae
