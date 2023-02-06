From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Mon, 06 Feb 2023 14:00:52 +0000
Message-ID: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move mkspecs files from `qt6.qtbase.dev` to the right `qt6.*.dev` derivations, where the tools are installed in `bin/` and `libexec/`, so `qmake` uses the right path for tools

mkspecs files are similar to pkgconfig or cmake files

the qt5 packages use a quick hack (`command -v`) to locate binaries ...

https://github.com/NixOS/nixpkgs/blob/216fbe09999764469066b1ccf05dcff45cf078e7/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch#L390

... but this is a more "proper" fix

fix #214765

ping @NickCao @OPNA2608

## build

`nix-build . -A qt6.qtbase.dev && mv result-dev qtbase-dev`

`find qtbase-dev/mkspecs/ -name "*.bak"`
```
qtbase-dev/mkspecs/features/qt_module_headers.prf.bak
qtbase-dev/mkspecs/features/qlalr.prf.bak
qtbase-dev/mkspecs/features/qt_docs.prf.bak
qtbase-dev/mkspecs/features/qgltf.prf.bak
qtbase-dev/mkspecs/features/win32/idcidl.prf.bak
qtbase-dev/mkspecs/features/win32/dumpcpp.prf.bak
qtbase-dev/mkspecs/features/win32/windeployqt.prf.bak
qtbase-dev/mkspecs/features/lrelease.prf.bak
qtbase-dev/mkspecs/features/moc.prf.bak
qtbase-dev/mkspecs/features/testcase.prf.bak
qtbase-dev/mkspecs/features/uic.prf.bak
qtbase-dev/mkspecs/features/qml_plugin.prf.bak
qtbase-dev/mkspecs/features/android/android.prf.bak
qtbase-dev/mkspecs/features/wayland-scanner.prf.bak
qtbase-dev/mkspecs/features/metatypes.prf.bak
qtbase-dev/mkspecs/features/qt_tracepoints.prf.bak
qtbase-dev/mkspecs/features/qt.prf.bak
qtbase-dev/mkspecs/features/resources.prf.bak
qtbase-dev/mkspecs/features/qmltestcase.prf.bak
```
`nix-build . -A qt6.qttools.dev && mv result-dev qttools-dev`
```
grep qtPrepareTool qttools-dev/mkspecs/features/lrelease.prf 
qtPrepareTool(QMAKE_LRELEASE, lrelease, , , /nix/store/7j3xdphwjbbpm1d3n84apd8z69a9dbvy-qttools-6.4.2-dev/bin)
```
&rarr; ok, instloc was patched

logs for qttools
```
brokenMkspecsFilesRestore: found tool: /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/bin/lrelease
brokenMkspecsFilesRestore: restoring mkspecs file: /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/mkspecs/features/lrelease.prf
brokenMkspecsFilesRestore: patching mkspecs file: /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/mkspecs/features/lrelease.prf
substituteStream(): WARNING: pattern '/nix/store/3rlw5rrrgfmvr1bba9z2j36cipavdfp6-qtbase-6.4.2-dev' doesn't match anything in file '/nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/mkspecs/features/lrelease.prf'
--- /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/mkspecs/features/lrelease.prf.bak     2023-02-06 16:28:14.167647765 +0000
+++ /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/mkspecs/features/lrelease.prf 2023-02-06 16:28:14.169647871 +0000
@@ -7,7 +7,7 @@
 # Otherwise, the .qm files are available in the build directory in LRELEASE_DIR.
 # They can also be automatically installed by setting QM_FILES_INSTALL_PATH.
 
-qtPrepareTool(QMAKE_LRELEASE, lrelease)
+qtPrepareTool(QMAKE_LRELEASE, lrelease, , , /nix/store/41gwq65mgm29ypcam780xcdnkab7mgj0-qttools-6.4.2-dev/bin)
 
 isEmpty(LRELEASE_DIR): LRELEASE_DIR = .qm
 isEmpty(QM_FILES_RESOURCE_PREFIX): QM_FILES_RESOURCE_PREFIX = i18n
```
dryrun brokenMkspecsFilesRestore
```
source pkgs/development/libraries/qt-6/functions/brokenMkspecsFilesRestore.sh
DEBUG=true DRYRUN=true brokenMkspecsFilesRestore qtbase-dev qttools-dev qttools-dev/bin qtPrepareTool

file_match_line=mkspecs/features/lrelease.prf.bak:qtPrepareTool(QMAKE_LRELEASE, lrelease)
match_line=qtPrepareTool(QMAKE_LRELEASE, lrelease)
mkspecs_file=mkspecs/features/lrelease.prf
funcname=qtPrepareTool
variable=QMAKE_LRELEASE
default_tool=lrelease
suffix=
prepare=
instloc=
tool_file=qttools-dev/bin/lrelease
brokenMkspecsFilesRestore: found tool: qttools-dev/bin/lrelease
brokenMkspecsFilesRestore: mkspecs file exists: qttools-dev/mkspecs/features/lrelease.prf
brokenMkspecsFilesRestore: patching mkspecs file: qttools-dev/mkspecs/features/lrelease.prf
chmod +w qttools-dev/mkspecs/features/lrelease.prf
cp qttools-dev/mkspecs/features/lrelease.prf qttools-dev/mkspecs/features/lrelease.prf.bak
substituteInPlace qttools-dev/mkspecs/features/lrelease.prf --replace qtbase-dev qttools-dev --replace qtPrepareTool(QMAKE_LRELEASE, lrelease) qtPrepareTool(QMAKE_LRELEASE, lrelease, , , qttools-dev/bin)
diff -u qttools-dev/mkspecs/features/lrelease.prf.bak qttools-dev/mkspecs/features/lrelease.prf
rm qttools-dev/mkspecs/features/lrelease.prf.bak
```
example app
testing build with [qtbase/examples/widgets/tools/i18n](https://code.qt.io/cgit/qt/qtbase.git/tree/examples/widgets/tools/i18n?h=6.4)

qtbase-example-i18n.nix
```nix
{ pkgs ? import ./. {} }:
with pkgs;
with qt6;
stdenv.mkDerivation {
name = "qtbase-example-i18n";
src = qtbase.src;
prePatch = ''
cd examples/widgets/tools/i18n
'';
# tries to install to ${qtbase.out}/examples/
installPhase = ''
mkdir -p $out/bin
cp i18n $out/bin
'';
nativeBuildInputs = [ qmake qttools wrapQtAppsHook ];
buildInputs = [ qtbase ];
}
```
&rarr; ok

## Things done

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214943
base-commit: 74ba886110339ef37e36517d96d94f88c720c508
