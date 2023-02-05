From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Sun, 05 Feb 2023 17:22:27 +0000
Message-ID: <214765.c1418183796@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418183796
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolving the binareis with `command -v` looks like a quick hack, this breaks when a different `lrelease` is in `$PATH`

the only way to override `lrelease` should be via `QMAKE_LRELEASE`

problem is that qttools depends on qtbase, so we need a setupHook

... or we move
`${qt6.qtbase.dev}/mkspecs/features/lrelease.prf` to
`${qt6.qttools.dev}/mkspecs/features/lrelease.prf`
with
```diff
-qtPrepareTool(QMAKE_LRELEASE, lrelease
+qtPrepareTool(QMAKE_LRELEASE, /nix/store/xxx-qttools-dev/bin/lrelease
```
&rarr; no

> /nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/bin//nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin/lrelease i18n/qml_en.ts -qm .qm/qml_en.qm
> /nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash: line 1: /nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/bin//nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin/lrelease: No such file or directory

&rarr; patch `cmd = $$instloc/$$2` with something like
`cmd = $$system("realpath --relative-base=$${instloc} $${2}"))`

seems to work, now qmake cannot find `qtbase-dev/libexec/rcc`

> qmake PREFIX=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test NIX_OUTPUT_OUT=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test NIX_OUTPUT_DEV=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test NIX_OUTPUT_BIN=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test NIX_OUTPUT_QML=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/yzp3mjp0dknrhsjxhwn12vk0cwgzfxpx-test/lib/qt-6/plugins CONFIG+=release LINUX_DISTRO=NixOS CONFIG+=WITH_I18N LRELEASE=/nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin/lrelease
> Info: creating stash file /build/qml-i18n/.qmake.stash
> sh: /nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/mkspecs/features/rcc): not found
>

&rarr; qtbase-dev/mkspecs/features/resources.prf - $$QMAKE_RCC

... success : )
```
LC_ALL=fr_FR.UTF-8 /nix/store/aa9i967q2s2xsqrq73y1vhhs9n360fcf-test/bin/qml-i18n
```
> Bonjour
```diff
--- /a/nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/mkspecs/features/qt_functions.prf    1970-01-01 01:00:01.000000000 +0100
+++ /b/nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/mkspecs/features/qt_functions.prf    2023-02-05 20:31:48.293837562 +0100
@@ -96,6 +96,10 @@
             instloc = $$5
         }
         cmd = $$instloc/$$2
+# patch: allow passing absolute path to qtPrepareTool
+        !exists($${cmd}) {
+          cmd = $$system("realpath --relative-base=$${instloc} $${2}")
+        }
         exists($${cmd}.pl) {
             $${1}_EXE = $${cmd}.pl
             cmd = perl -w $$system_path($${cmd}.pl)

--- /a/nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/mkspecs/features/lrelease.prf        1970-01-01 01:00:01.000000000 +0100
+++ /b/nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/mkspecs/features/lrelease.prf       2023-02-05 20:35:00.685916660 +0100
@@ -7,7 +7,7 @@
 # Otherwise, the .qm files are available in the build directory in LRELEASE_DIR.
 # They can also be automatically installed by setting QM_FILES_INSTALL_PATH.
 
-qtPrepareTool(QMAKE_LRELEASE, lrelease)
+qtPrepareTool(QMAKE_LRELEASE, /nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin/lrelease)
 
 isEmpty(LRELEASE_DIR): LRELEASE_DIR = .qm
 isEmpty(QM_FILES_RESOURCE_PREFIX): QM_FILES_RESOURCE_PREFIX = i18n
```
alternative: set $$5 = instloc = /nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin in the qtPrepareTool call

----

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
btw, im using my [writable-nix-store](https://discourse.nixos.org/t/writable-nix-store/18964) for prototyping the patch
```sh
nix-build . -A qt6.qtbase.dev && mv result-dev qtbase-dev
nix-build . -A qt6.qttools.dev && mv result-dev qttools-dev
sudo ./writable-nix-store.js start
sudo mkdir qttools-dev/mkspecs/features
sudo mv qttools-dev/mkspecs/features/lrelease.prf qttools-dev/mkspecs/features
sudo $EDITOR qttools-dev/mkspecs/features/lrelease.prf
...
```
