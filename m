From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] treewide: use pkgsOn instead of pkgsCross
Date: Sat, 19 Aug 2023 01:19:30 +0000
Message-ID: <250073.patch.ff6f4f32f48c@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/ff6f4f32f48c0d060f8610651bf7b2608228e702
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix     |  2 +-
 nixos/tests/systemd-binfmt.nix                | 10 ++++----
 nixos/tests/wine.nix                          |  4 ++--
 pkgs/applications/editors/eclipse/default.nix |  2 +-
 pkgs/applications/emulators/wine/packages.nix | 10 ++++----
 .../networking/browsers/firefox/common.nix    |  8 +++----
 .../networking/cloudflared/tests.nix          |  6 ++---
 .../virtualization/spike/default.nix          |  4 ++--
 pkgs/build-support/docker/examples.nix        |  6 ++---
 pkgs/development/compilers/openjdk/19.nix     |  2 +-
 pkgs/development/compilers/openjdk/20.nix     |  2 +-
 .../compilers/temurin-bin/jdk-linux-base.nix  |  2 +-
 .../libraries/freetype/default.nix            |  2 +-
 .../gobject-introspection/wrapper.nix         |  2 +-
 .../tools/fusee-launcher/default.nix          |  4 ++--
 pkgs/misc/arm-trusted-firmware/default.nix    |  6 ++---
 pkgs/misc/dxvk/default.nix                    | 14 +++++------
 pkgs/os-specific/linux/systemd/default.nix    |  8 ++++---
 pkgs/servers/klipper/klipper-firmware.nix     |  4 ++--
 pkgs/servers/klipper/klipper-flash.nix        |  4 ++--
 pkgs/servers/klipper/klipper-genconf.nix      |  4 ++--
 pkgs/test/cross/default.nix                   | 24 +++++++++----------
 pkgs/test/make-binary-wrapper/default.nix     |  8 +++++--
 pkgs/tools/misc/qmk/default.nix               | 10 ++++----
 pkgs/top-level/all-packages.nix               | 18 +++++++-------
 pkgs/top-level/release-haskell.nix            |  6 ++---
 26 files changed, 89 insertions(+), 83 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 708c577ec1ed..d5e0daffb564 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -46,7 +46,7 @@ let
         type = types.listOf types.package;
         default = [ pkgs.OVMF.fd ];
         defaultText = literalExpression "[ pkgs.OVMF.fd ]";
-        example = literalExpression "[ pkgs.OVMFFull.fd pkgs.pkgsCross.aarch64-multiplatform.OVMF.fd ]";
+        example = literalExpression "[ pkgs.OVMFFull.fd pkgs.pkgsOn.aarch64.unknown.linux.gnu.OVMF.fd ]";
         description = lib.mdDoc ''
           List of OVMF packages to use. Each listed package must contain files names FV/OVMF_CODE.fd and FV/OVMF_VARS.fd or FV/AAVMF_CODE.fd and FV/AAVMF_VARS.fd
         '';
diff --git a/nixos/tests/systemd-binfmt.nix b/nixos/tests/systemd-binfmt.nix
index b16fda0ddb1a..2806d34af9e4 100644
--- a/nixos/tests/systemd-binfmt.nix
+++ b/nixos/tests/systemd-binfmt.nix
@@ -39,8 +39,8 @@ in {
     };
 
     testScript = let
-      helloArmv7l = pkgs.pkgsCross.armv7l-hf-multiplatform.hello;
-      helloAarch64 = pkgs.pkgsCross.aarch64-multiplatform.hello;
+      helloArmv7l = pkgs.pkgsOn.armv7l.unknown.linux.gnueabihf.hello;
+      helloAarch64 = pkgs.pkgsOn.aarch64.unknown.linux.gnu.hello;
     in ''
       machine.start()
 
@@ -62,7 +62,7 @@ in {
       ];
     };
     testScript = let
-      testAarch64 = expectArgv0 pkgs.pkgsCross.aarch64-multiplatform;
+      testAarch64 = expectArgv0 pkgs.pkgsOn.aarch64.unknown.linux.gnu;
     in ''
       machine.start()
       machine.succeed("exec -a meow ${testAarch64} meow")
@@ -77,8 +77,8 @@ in {
       ];
     };
     testScript = let
-      helloAarch64 = pkgs.pkgsCross.aarch64-multiplatform.hello;
-      libredirectAarch64 = pkgs.pkgsCross.aarch64-multiplatform.libredirect;
+      helloAarch64 = pkgs.pkgsOn.aarch64.unknown.linux.gnu.hello;
+      libredirectAarch64 = pkgs.pkgsOn.aarch64.unknown.linux.gnu.libredirect;
     in ''
       machine.start()
 
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index 7cbe7ac94f1e..0fd6564147a8 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -6,8 +6,8 @@ let
   inherit (pkgs.lib) concatMapStrings listToAttrs optionals optionalString;
   inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
 
-  hello32 = "${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe";
-  hello64 = "${pkgs.pkgsCross.mingwW64.hello}/bin/hello.exe";
+  hello32 = "${pkgs.pkgsOn.i686.w64.windows.gnu.hello}/bin/hello.exe";
+  hello64 = "${pkgs.pkgsOn.x86_64.w64.windows.gnu.hello}/bin/hello.exe";
 
   makeWineTest = packageSet: exes: variant: rec {
     name = "${packageSet}-${variant}";
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 686ec3681183..d924216ee983 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -10,7 +10,7 @@
 # find the downloads needed for new versions
 #
 # to test:
-# for e in cpp modeling platform sdk java jee committers rcp; do for s in pkgs pkgsCross.aarch64-multiplatform; do echo; echo $s $e; nix build -f default.nix ${s}.eclipses.eclipse-${e} -o eclipse-${s}-${e}; done; done
+# for e in cpp modeling platform sdk java jee committers rcp; do for s in pkgs pkgsOn.aarch64.unknown.linux.gnu; do echo; echo $s $e; nix build -f default.nix ${s}.eclipses.eclipse-${e} -o eclipse-${s}-${e}; done; done
 
 let
   platform_major = "4";
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 21e0db3e7b60..9d7bbe4a443b 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -1,4 +1,4 @@
-{ stdenv_32bit, lib, pkgs, pkgsi686Linux, pkgsCross, callPackage, substituteAll, moltenvk,
+{ stdenv_32bit, lib, pkgs, pkgsi686Linux, pkgsOn, callPackage, substituteAll, moltenvk,
   wineRelease ? "stable",
   supportFlags
 }:
@@ -11,7 +11,7 @@ in with src; {
     inherit src version supportFlags patches moltenvk;
     pkgArches = [ pkgsi686Linux ];
     geckos = [ gecko32 ];
-    mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
+    mingwGccs = [ pkgsOn.i686.w64.windows.gnu.buildPackages.gcc ];
     monos =  [ mono ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
@@ -19,7 +19,7 @@ in with src; {
     pname = "wine64";
     inherit src version supportFlags patches moltenvk;
     pkgArches = [ pkgs ];
-    mingwGccs = with pkgsCross; [ mingwW64.buildPackages.gcc ];
+    mingwGccs = [ pkgsOn.x86_64.w64.windows.gnu.buildPackages.gcc ];
     geckos = [ gecko64 ];
     monos =  [ mono ];
     configureFlags = [ "--enable-win64" ];
@@ -32,7 +32,7 @@ in with src; {
     stdenv = stdenv_32bit;
     pkgArches = [ pkgs pkgsi686Linux ];
     geckos = [ gecko32 gecko64 ];
-    mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc mingwW64.buildPackages.gcc ];
+    mingwGccs = [ pkgsOn.i686.w64.windows.gnu.buildPackages.gcc pkgsOn.x86_64.w64.windows.gnu.buildPackages.gcc ];
     monos =  [ mono ];
     buildScript = substituteAll {
         src = ./builder-wow.sh;
@@ -46,7 +46,7 @@ in with src; {
     pname = "wine-wow64";
     inherit src version supportFlags patches moltenvk;
     pkgArches = [ pkgs ];
-    mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc mingwW64.buildPackages.gcc ];
+    mingwGccs = [ pkgsOn.i686.w64.windows.gnu.buildPackages.gcc pkgsOn.x86_64.w64.windows.gnu.buildPackages.gcc ];
     geckos = [ gecko64 ];
     monos =  [ mono ];
     configureFlags = [ "--enable-archs=x86_64,i386" ];
diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 753e1c9d59ef..979ca08dc6c1 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -34,7 +34,7 @@
 , nodejs
 , perl
 , pkg-config
-, pkgsCross # wasm32 rlbox
+, pkgsOn # wasm32 rlbox
 , python3
 , runCommand
 , rustc
@@ -171,7 +171,7 @@ let
   # We only link c++ libs here, our compiler wrapper can find wasi libc and crt itself.
   wasiSysRoot = runCommand "wasi-sysroot" {} ''
     mkdir -p $out/lib/wasm32-wasi
-    for lib in ${pkgsCross.wasi32.llvmPackages.libcxx}/lib/* ${pkgsCross.wasi32.llvmPackages.libcxxabi}/lib/*; do
+    for lib in ${pkgsOn.wasm32.unknown.wasi."".llvmPackages.libcxx}/lib/* ${pkgsOn.wasm32.unknown.wasi."".llvmPackages.libcxxabi}/lib/*; do
       ln -s $lib $out/lib/wasm32-wasi
     done
   '';
@@ -317,8 +317,8 @@ buildStdenv.mkDerivation {
     export MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=system
 
     # RBox WASM Sandboxing
-    export WASM_CC=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}cc
-    export WASM_CXX=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}c++
+    export WASM_CC=${pkgsOn.wasm32.unknown.wasi."".stdenv.cc}/bin/${pkgsOn.wasm32.unknown.wasi."".stdenv.cc.targetPrefix}cc
+    export WASM_CXX=${pkgsOn.wasm32.unknown.wasi."".stdenv.cc}/bin/${pkgsOn.wasm32.unknown.wasi."".stdenv.cc.targetPrefix}c++
   '' + lib.optionalString pgoSupport ''
     if [ -e "$TMPDIR/merged.profdata" ]; then
       echo "Configuring with profiling data"
diff --git a/pkgs/applications/networking/cloudflared/tests.nix b/pkgs/applications/networking/cloudflared/tests.nix
index 8314e84075fd..65197401df9c 100644
--- a/pkgs/applications/networking/cloudflared/tests.nix
+++ b/pkgs/applications/networking/cloudflared/tests.nix
@@ -1,4 +1,4 @@
-{ version, lib, stdenv, pkgsCross, testers, cloudflared, runCommand, wine, wine64 }:
+{ version, lib, stdenv, pkgsOn, testers, cloudflared, runCommand, wine, wine64 }:
 
 let
   inherit (stdenv) buildPlatform;
@@ -25,7 +25,7 @@ in
   runs-through-wine = runCommand "cloudflared-${version}-runs-through-wine"
     {
       nativeBuildInputs = [ wine ];
-      exe = "${pkgsCross.mingw32.cloudflared}/bin/cloudflared.exe";
+      exe = "${pkgsOn.i686.w64.windows.gnu.cloudflared}/bin/cloudflared.exe";
     } ''
     export HOME="$(mktemp -d)"
     wine $exe help
@@ -35,7 +35,7 @@ in
   runs-through-wine64 = runCommand "cloudflared-${version}-runs-through-wine64"
     {
       nativeBuildInputs = [ wine64 ];
-      exe = "${pkgsCross.mingwW64.cloudflared}/bin/cloudflared.exe";
+      exe = "${pkgsOn.x86_64.w64.windows.gnu.cloudflared}/bin/cloudflared.exe";
     } ''
     export HOME="$(mktemp -d)"
     wine64 $exe help
diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
index df967339f8f0..e390381a69a8 100644
--- a/pkgs/applications/virtualization/spike/default.nix
+++ b/pkgs/applications/virtualization/spike/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, dtc, pkgsCross }:
+{ lib, stdenv, fetchFromGitHub, dtc, pkgsOn }:
 
 stdenv.mkDerivation rec {
   pname = "spike";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase =
     let
-      riscvPkgs = pkgsCross.riscv64-embedded;
+      riscvPkgs = pkgsOn.riscv64."".none.elf;
     in
     ''
       runHook preInstallCheck
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 5784e650dc2e..4483ff5a4f2e 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -7,7 +7,7 @@
 #  $ nix-build '<nixpkgs>' -A dockerTools.examples.redis
 #  $ docker load < result
 
-{ pkgs, buildImage, buildLayeredImage, fakeNss, pullImage, shadowSetup, buildImageWithNixDb, pkgsCross, streamNixShellImage }:
+{ pkgs, buildImage, buildLayeredImage, fakeNss, pullImage, shadowSetup, buildImageWithNixDb, pkgsOn, streamNixShellImage }:
 
 let
   nixosLib = import ../../../nixos/lib {
@@ -539,8 +539,8 @@ rec {
   cross = let
     # Cross compile for x86_64 if on aarch64
     crossPkgs =
-      if pkgs.stdenv.hostPlatform.system == "aarch64-linux" then pkgsCross.gnu64
-      else pkgsCross.aarch64-multiplatform;
+      if pkgs.stdenv.hostPlatform.system == "aarch64-linux" then pkgsOn.x86_64.unknown.linux.gnu
+      else pkgsOn.aarch64.unknown.linux.gnu;
   in crossPkgs.dockerTools.buildImage {
     name = "hello-cross";
     tag = "latest";
diff --git a/pkgs/development/compilers/openjdk/19.nix b/pkgs/development/compilers/openjdk/19.nix
index 214831a3d569..1f4748d7ea0b 100644
--- a/pkgs/development/compilers/openjdk/19.nix
+++ b/pkgs/development/compilers/openjdk/19.nix
@@ -4,7 +4,7 @@
 , libXi, libXinerama, libXcursor, libXrandr, fontconfig, openjdk19-bootstrap
 , ensureNewerSourcesForZipFilesHook
 , setJavaClassPath
-# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
+# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsOn.javascript.unknown.ghcjs."".buildPackages
 # which should be fixable, this is a no-rebuild workaround for GHC.
 , headless ? stdenv.targetPlatform.isGhcjs
 , enableJavaFX ? false, openjfx
diff --git a/pkgs/development/compilers/openjdk/20.nix b/pkgs/development/compilers/openjdk/20.nix
index 105a1cc7b35d..986f7e9f2dfc 100644
--- a/pkgs/development/compilers/openjdk/20.nix
+++ b/pkgs/development/compilers/openjdk/20.nix
@@ -4,7 +4,7 @@
 , libXi, libXinerama, libXcursor, libXrandr, fontconfig, openjdk20-bootstrap
 , ensureNewerSourcesForZipFilesHook
 , setJavaClassPath
-# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
+# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsOn.javascript.unknown.ghcjs."".buildPackages
 # which should be fixable, this is a no-rebuild workaround for GHC.
 , headless ? stdenv.targetPlatform.isGhcjs
 , enableJavaFX ? false, openjfx
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index b8726749bef8..2fc4edff0103 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -20,7 +20,7 @@
 # runtime dependencies
 , cups
 # runtime dependencies for GTK+ Look and Feel
-# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
+# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsOn.javascript.unknown.ghcjs."".buildPackages
 # which should be fixable, this is a no-rebuild workaround for GHC.
 , gtkSupport ? !stdenv.targetPlatform.isGhcjs
 , cairo
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index f4a81633f54b..9f90d6775092 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   postInstall = glib.flattenInclude
-    # pkgsCross.mingwW64.pkg-config doesn't build
+    # pkgsOn.x86_64.w64.windows.gnu.pkg-config doesn't build
     # makeWrapper doesn't cross-compile to windows #120726
     + lib.optionalString (!stdenv.hostPlatform.isMinGW) ''
     substituteInPlace $dev/bin/freetype-config \
diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 53b1a35f8212..246d545ade85 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -7,7 +7,7 @@
 }@_args:
 
 # to build, run
-# `nix build ".#pkgsCross.aarch64-multiplatform.buildPackages.gobject-introspection"`
+# `nix build ".#pkgsOn.aarch64.unknown.linux.gnu.buildPackages.gobject-introspection"`
 
 # a comment for both depsTargetTargetPropagated's
 # add self to buildInputs to avoid needing to add gobject-introspection to buildInputs in addition to nativeBuildInputs
diff --git a/pkgs/development/tools/fusee-launcher/default.nix b/pkgs/development/tools/fusee-launcher/default.nix
index 08cf6caae3ef..0b8818ea114f 100644
--- a/pkgs/development/tools/fusee-launcher/default.nix
+++ b/pkgs/development/tools/fusee-launcher/default.nix
@@ -2,7 +2,7 @@
 , python3Packages
 , python3
 , fetchFromGitHub
-, pkgsCross
+, pkgsOn
 , makeWrapper
 } :
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
       --prefix PYTHONPATH : "$PYTHONPATH:$(toPythonPath $out)"
   '';
 
-  nativeBuildInputs = [ pkgsCross.arm-embedded.buildPackages.gcc makeWrapper python3Packages.wrapPython ];
+  nativeBuildInputs = [ pkgsOn.arm."".none.eabi.buildPackages.gcc makeWrapper python3Packages.wrapPython ];
   buildInputs = [ python3 python3Packages.pyusb ];
   pythonPath = with python3Packages; [ pyusb ];
 
diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 92bd7e0bee5b..0260c7b2e3fa 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, openssl, pkgsCross, buildPackages
+{ lib, stdenv, fetchFromGitHub, openssl, pkgsOn, buildPackages
 
 # Warning: this blob (hdcp.bin) runs on the main CPU (not the GPU) at
 # privilege level EL3, which is above both the kernel and the
@@ -47,13 +47,13 @@ let
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
     # For Cortex-M0 firmware in RK3399
-    nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
+    nativeBuildInputs = [ pkgsOn.arm."".none.eabi.stdenv.cc ];
 
     buildInputs = [ openssl ];
 
     makeFlags = [
       "HOSTCC=$(CC_FOR_BUILD)"
-      "M0_CROSS_COMPILE=${pkgsCross.arm-embedded.stdenv.cc.targetPrefix}"
+      "M0_CROSS_COMPILE=${pkgsOn.arm."".none.eabi.stdenv.cc.targetPrefix}"
       "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
       # binutils 2.39 regression
       # `warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions`
diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
index 88b7e5b104fb..5341467a1f67 100644
--- a/pkgs/misc/dxvk/default.nix
+++ b/pkgs/misc/dxvk/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
-, pkgsCross
+, pkgsOn
 , stdenv
 , bash
 }:
@@ -9,11 +9,11 @@
 stdenvNoCC.mkDerivation (finalAttrs:
   let
     dxvk32 = if stdenv.isDarwin
-      then pkgsCross.mingw32.dxvk_1.override { enableMoltenVKCompat = true; }
-      else pkgsCross.mingw32.dxvk_2;
+      then pkgsOn.i686.w64.windows.gnu.dxvk_1.override { enableMoltenVKCompat = true; }
+      else pkgsOn.i686.w64.windows.gnu.dxvk_2;
     dxvk64 = if stdenv.isDarwin
-      then pkgsCross.mingwW64.dxvk_1.override { enableMoltenVKCompat = true; }
-      else pkgsCross.mingwW64.dxvk_2;
+      then pkgsOn.x86_64.w64.windows.gnu.dxvk_1.override { enableMoltenVKCompat = true; }
+      else pkgsOn.x86_64.w64.windows.gnu.dxvk_2;
   in
   {
     pname = "dxvk";
@@ -31,8 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs:
         --subst-var-by bash ${bash} \
         --subst-var-by dxvk32 ${dxvk32} \
         --subst-var-by dxvk64 ${dxvk64} \
-        --subst-var-by mcfgthreads32 "${pkgsCross.mingw32.windows.mcfgthreads_pre_gcc_13}" \
-        --subst-var-by mcfgthreads64 "${pkgsCross.mingwW64.windows.mcfgthreads_pre_gcc_13}"
+        --subst-var-by mcfgthreads32 "${pkgsOn.i686.w64.windows.gnu.windows.mcfgthreads_pre_gcc_13}" \
+        --subst-var-by mcfgthreads64 "${pkgsOn.x86_64.w64.windows.gnu.windows.mcfgthreads_pre_gcc_13}"
       chmod a+x $out/bin/setup_dxvk.sh
       declare -A dxvks=( [x32]=${dxvk32} [x64]=${dxvk64} )
       for arch in "''${!dxvks[@]}"; do
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index ed4204b9d11a..c83af47b4a91 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -3,7 +3,7 @@
 { stdenv
 , lib
 , nixosTests
-, pkgsCross
+, pkgsOn
 , fetchFromGitHub
 , fetchpatch
 , fetchzip
@@ -74,7 +74,7 @@
   # Note: llvmPackages is explicitly taken from buildPackages instead of relying
   # on splicing. Splicing will evaluate the adjacent (pkgsHostTarget) llvmPackages
   # which is sometimes problematic: llvmPackages.clang looks at targetPackages.stdenv.cc
-  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we explicitly
+  # which, in the unfortunate case of pkgsOn.javascript.unknown.ghcjs."", `throw`s. If we explicitly
   # take buildPackages.llvmPackages, this is no problem because
   # `buildPackages.targetPackages.stdenv.cc == stdenv.cc` relative to us. Working
   # around this is important, because systemd is in the dependency closure of
@@ -760,7 +760,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       inherit (nixosTests) switchTest;
-      cross = pkgsCross.${if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"}.systemd;
+      cross = if stdenv.buildPlatform.isAarch64
+              then pkgsOn.x86_64.unknown.linux.gnu.systemd
+              else pkgsOn.aarch64.unknown.linux.gnu.systemd;
     };
   };
 
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 2f40c6fd86a4..a361d01b9082 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , pkg-config
-, pkgsCross
+, pkgsOn
 , bintools-unwrapped
 , libffi
 , libusb1
@@ -20,7 +20,7 @@
 
   nativeBuildInputs = [
     python3
-    pkgsCross.avr.stdenv.cc
+    pkgsOn.avr.unknown.none."".stdenv.cc
     gcc-arm-embedded
     bintools-unwrapped
     libffi
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index 2f37745fd631..72c8397063ad 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -1,7 +1,7 @@
 { lib
 , writeShellApplication
 , gnumake
-, pkgsCross
+, pkgsOn
 , klipper
 , klipper-firmware
 , python3
@@ -20,7 +20,7 @@ writeShellApplication {
   name = "klipper-flash-${mcu}";
   runtimeInputs = [
     python3
-    pkgsCross.avr.stdenv.cc
+    pkgsOn.avr.unknown.none."".stdenv.cc
     gnumake
   ] ++ lib.optionals (boardArch == "avr") [ avrdude ] ++ lib.optionals (boardArch == "stm32") [ stm32flash ];
   text = ''
diff --git a/pkgs/servers/klipper/klipper-genconf.nix b/pkgs/servers/klipper/klipper-genconf.nix
index d810bccd4366..6066bdbea30e 100644
--- a/pkgs/servers/klipper/klipper-genconf.nix
+++ b/pkgs/servers/klipper/klipper-genconf.nix
@@ -2,12 +2,12 @@
 , klipper
 , python3
 , gnumake
-, pkgsCross
+, pkgsOn
 }: writeShellApplication {
   name = "klipper-genconf";
   runtimeInputs = [
     python3
-    pkgsCross.avr.stdenv.cc
+    pkgsOn.avr.unknown.none."".stdenv.cc
     gnumake
   ];
   text = ''
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index ff83aedca123..80f9a96afcf3 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -110,7 +110,7 @@ let
   # see https://github.com/NixOS/nixpkgs/issues/213453
   # this is a good test of a lot of tricky glibc/libgcc corner cases
   mbuffer = let
-    mbuffer = pkgs.pkgsCross.aarch64-multiplatform.mbuffer;
+    mbuffer = pkgs.pkgsOn.aarch64.unknown.linux.gnu.mbuffer;
     emulator = with lib.systems; (elaborate examples.aarch64-multiplatform).emulator pkgs;
   in
     pkgs.runCommand "test-mbuffer" {} ''
@@ -129,21 +129,21 @@ let
   # calls here.
   sanity = [
     mbuffer
-    #pkgs.pkgsCross.gnu64.bash # https://github.com/NixOS/nixpkgs/issues/243164
+    #pkgs.pkgsOn.x86_64.unknown.linux.gnu.bash # https://github.com/NixOS/nixpkgs/issues/243164
     pkgs.gcc_multi.cc
     pkgs.pkgsMusl.stdenv
     pkgs.pkgsLLVM.stdenv
     pkgs.pkgsStatic.bash
-    pkgs.pkgsCross.arm-embedded.stdenv
-    pkgs.pkgsCross.sheevaplug.stdenv  # for armv5tel
-    pkgs.pkgsCross.raspberryPi.stdenv  # for armv6l
-    pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv
-    pkgs.pkgsCross.m68k.stdenv
-    pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc
-    pkgs.pkgsCross.powernv.pkgsBuildTarget.gcc
-    pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
-    pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
-    pkgs.pkgsCross.mingwW64.stdenv
+    pkgs.pkgsOn.arm."".none.eabi.stdenv
+    pkgs.pkgsOn.armv5tel.unknown.linux.gnueabi.stdenv  # for armv5tel
+    pkgs.pkgsOn.armv6l.unknown.linux.gnueabihf.stdenv  # for armv6l
+    pkgs.pkgsOn.armv7l.unknown.linux.gnueabihf.stdenv
+    pkgs.pkgsOn.m68k.unknown.linux.gnu.stdenv
+    pkgs.pkgsOn.aarch64.unknown.linux.gnu.pkgsBuildTarget.gcc
+    pkgs.pkgsOn.powerpc64le.unknown.linux.gnu.pkgsBuildTarget.gcc
+    pkgs.pkgsOn.mips64el.unknown.linux.gnuabi64.stdenv
+    pkgs.pkgsOn.mips64el.unknown.linux.gnuabin32.stdenv
+    pkgs.pkgsOn.x86_64.w64.windows.gnu.stdenv
   ];
 
 in {
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 4c6fffd100a7..42ea87b1e226 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, pkgsCross
+, pkgsOn
 , makeBinaryWrapper
 , writeText
 , runCommand
@@ -52,7 +52,11 @@ let
     "prefix"
     "suffix"
   ] makeGoldenTest // lib.optionalAttrs (! stdenv.isDarwin) {
-    cross = pkgsCross.${if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"}.callPackage ./cross.nix { };
+    cross =
+      (if stdenv.buildPlatform.isAarch64
+      then pkgsOn.x86_64.unknown.linux.gnu
+      else pkgsOn.aarch64.unknown.linux.gnu)
+        .callPackage ./cross.nix { };
   };
 in
 
diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index 598258d5cf04..364faec5b005 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -1,7 +1,7 @@
 { lib
 , python3
 , fetchPypi
-, pkgsCross
+, pkgsOn
 , avrdude
 , dfu-programmer
 , dfu-util
@@ -41,10 +41,10 @@ python3.pkgs.buildPythonApplication rec {
     teensy-loader-cli
     gcc-arm-embedded
     gnumake
-    pkgsCross.avr.buildPackages.binutils
-    pkgsCross.avr.buildPackages.binutils.bintools
-    pkgsCross.avr.buildPackages.gcc8
-    pkgsCross.avr.libcCross
+    pkgsOn.avr.unknown.none."".buildPackages.binutils
+    pkgsOn.avr.unknown.none."".buildPackages.binutils.bintools
+    pkgsOn.avr.unknown.none."".buildPackages.gcc8
+    pkgsOn.avr.unknown.none."".libcCross
   ];
 
   # no tests implemented
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4915ab18a3ae..142b4a658696 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2477,7 +2477,7 @@ with pkgs;
     hello-x86_64 = if stdenv.hostPlatform.isx86_64 then
       hello
     else
-      pkgsCross.gnu64.hello;
+      pkgsOn.x86_64.unknown.linux.gnu.hello;
   };
 
   caprice32 = callPackage ../applications/emulators/caprice32 { };
@@ -3330,7 +3330,7 @@ with pkgs;
 
   # Derivation's result is not used by nixpkgs. Useful for validation for
   # regressions of bootstrapTools on hydra and on ofborg. Example:
-  #     pkgsCross.aarch64-multiplatform.freshBootstrapTools.build
+  #     pkgsOn.aarch64.unknown.linux.gnu.freshBootstrapTools.build
   freshBootstrapTools = if stdenv.hostPlatform.isDarwin then
     callPackage ../stdenv/darwin/make-bootstrap-tools.nix {
       localSystem = stdenv.buildPlatform;
@@ -14792,7 +14792,7 @@ with pkgs;
   xbursttools = callPackage ../tools/misc/xburst-tools {
     # It needs a cross compiler for mipsel to build the firmware it will
     # load into the Ben Nanonote
-    gccCross = pkgsCross.ben-nanonote.buildPackages.gccWithoutTargetLibc;
+    gccCross = pkgsOn.mipsel.unknown.linux.uclibc.buildPackages.gccWithoutTargetLibc;
     autoconf = buildPackages.autoconf269;
   };
 
@@ -17352,8 +17352,8 @@ with pkgs;
 
   tinygo = callPackage ../development/compilers/tinygo {
     llvmPackages = llvmPackages_14;
-    avrgcc = pkgsCross.avr.buildPackages.gcc;
-    wasi-libc = pkgsCross.wasi32.wasilibc;
+    avrgcc = pkgsOn.avr.unknown.none."".buildPackages.gcc;
+    wasi-libc = pkgsOn.wasm32.unknown.wasi."".wasilibc;
     # go 1.20 build failure
     go = go_1_19;
     buildGoModule = buildGo119Module;
@@ -24863,8 +24863,8 @@ with pkgs;
   s2n-tls = callPackage ../development/libraries/s2n-tls { };
 
   simavr = callPackage ../development/tools/simavr {
-    avrgcc = pkgsCross.avr.buildPackages.gcc;
-    avrlibc = pkgsCross.avr.libcCross;
+    avrgcc = pkgsOn.avr.unknown.none."".buildPackages.gcc;
+    avrlibc = pkgsOn.avr.unknown.none."".libcCross;
     inherit (darwin.apple_sdk.frameworks) GLUT;
   };
 
@@ -40154,8 +40154,8 @@ with pkgs;
   glava = callPackage ../applications/misc/glava { };
 
   gnuk = callPackage ../misc/gnuk {
-    gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
-    binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
+    gcc-arm-embedded = pkgsOn.arm."".none.eabi.buildPackages.gcc12;
+    binutils-arm-embedded = pkgsOn.arm."".none.eabi.buildPackages.binutils;
   };
 
   go365 = callPackage ../tools/security/go365 { };
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 1c5615d5dbb1..dd9e6dc6940b 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -451,7 +451,7 @@ let
             };
           };
 
-      pkgsCross.ghcjs =
+      pkgsOn.javascript.unknown.ghcjs."" =
         removePlatforms
           [
             # Hydra output size of 3GB is exceeded
@@ -459,14 +459,14 @@ let
           ]
           {
             haskellPackages = {
-              inherit (packagePlatforms pkgs.pkgsCross.ghcjs.haskellPackages)
+              inherit (packagePlatforms pkgs.pkgsOn.javascript.unknown.ghcjs."".haskellPackages)
                 ghc
                 hello
               ;
             };
 
             haskell.packages.ghcHEAD = {
-              inherit (packagePlatforms pkgs.pkgsCross.ghcjs.haskell.packages.ghcHEAD)
+              inherit (packagePlatforms pkgs.pkgsOn.javascript.unknown.ghcjs."".haskell.packages.ghcHEAD)
                 ghc
                 hello
               ;
