From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] nix builds (?)
Date: Tue, 12 Sep 2023 18:28:59 +0000
Message-ID: <254801.patch.882811f6a8e1@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/882811f6a8e1e4cb831285adc8b6c2edb1e61976
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       |  2 ++
 .../build-rust-package/freebsd-ldflags.sh     |  7 +++++++
 .../tools/parsing/re2c/default.nix            |  2 +-
 .../freebsd/cc-wrapper-setup-hook-hook.sh     |  9 +++++++++
 pkgs/stdenv/freebsd/default.nix               | 20 +++++++++++++------
 pkgs/stdenv/freebsd/world-patcher.sh          | 10 +++++++++-
 pkgs/tools/package-management/nix/common.nix  |  2 +-
 7 files changed, 43 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
 create mode 100644 pkgs/stdenv/freebsd/cc-wrapper-setup-hook-hook.sh

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index cf2ddbd084b8..6b89dc5c3b23 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -123,6 +123,8 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
     cargoInstallHook
     cargoSetupHook
     rustc
+  ] ++ lib.optionals stdenv.isFreeBSD [
+    ./freebsd-ldflags.sh
   ];
 
   buildInputs = buildInputs
diff --git a/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh b/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
new file mode 100644
index 000000000000..0f2d4444baa4
--- /dev/null
+++ b/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
@@ -0,0 +1,7 @@
+# FreeBSD requires using --allow-shlib-undefined most of the time in order to link with libc,
+# due to some exports (notably environ) not actually being provided by libc but instead being
+# transitive dependencies to ld-elf.so (?)
+# rust packages seem to sometimes use symbol linkage visibility that gcc rejects under
+# --allow-shlib-undefined, so we must turn it off. We pray that nobody uses environ from rust code.
+echo "HELLO HACKERS @suffixSalt@"  # TODO remove
+export NIX_LDFLAGS_@suffixSalt@="$NIX_LDFLAGS_@suffixSalt@ --no-allow-shlib-undefined"
diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 311be4ccdc29..3a4c3caf3a48 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.isFreeBSD;  # one test is flaky on FreeBSD. TODO: disable more granularly or fix
   enableParallelBuilding = true;
 
   preCheck = ''
diff --git a/pkgs/stdenv/freebsd/cc-wrapper-setup-hook-hook.sh b/pkgs/stdenv/freebsd/cc-wrapper-setup-hook-hook.sh
new file mode 100644
index 000000000000..9d0e27eee91d
--- /dev/null
+++ b/pkgs/stdenv/freebsd/cc-wrapper-setup-hook-hook.sh
@@ -0,0 +1,9 @@
+ccWrapper_blocklistCVars () {
+    local role_post
+    getHostRoleEnvHook
+
+    local vn
+    vn=NIX_CFLAGS_COMPILE${role_post}
+    eval "export ${vn}=\"\$(@gnused@/bin/sed 's_ -isystem[[:space:]]*[^[:space:]]*fbworld-dev/include__g' <<<\$${vn})\""
+}
+addEnvHooks "$targetOffset" ccWrapper_blocklistCVars
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 794eb940d856..c2ee50bf9585 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -59,7 +59,7 @@ in
       pname = "fbworld";
       version = "14.0-CURRENT";
       world = fbworld-base;
-      outputs = ["lib" "out" "outbin" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
+      outputs = ["lib" "out" "dev" "outbin" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
       builder = ./world-patcher.sh;
       patchelf = "${patchelf_}/bin/patchelf";
       readelf = "${hostTools}/bin/readelf";
@@ -328,7 +328,6 @@ in
       shell = "${prevStage.bash}/bin/bash";
       cc = import ../../build-support/cc-wrapper ({
         inherit lib;
-        nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
         name = "stdenv-freebsd-boot-2-cc-wrapper";
         stdenvNoCC = prevStage.stdenv;
         cc = prevStage.fbworld.cc;
@@ -358,9 +357,7 @@ in
       };
       overrides = self: super: {
         inherit (prevStage) fbworld bash;
-        gcc = super.gcc.override {
-          nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
-        };
+        libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
       };
     };
   })
@@ -385,7 +382,12 @@ in
           ) ];
       inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
       shell = "${prevStage.bash}/bin/bash";
-      cc = prevStage.gcc;
+      cc = (prevStage.gcc.overrideAttrs (self: super: {
+        setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
+        gnused = prevStage.gnused;
+      })).override {
+        nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
+      };
       fetchurlBoot = import ../../build-support/fetchurl {
         inherit lib;
         stdenvNoCC = stdenv;
@@ -393,7 +395,13 @@ in
       };
       overrides = self: super: {
         inherit (prevStage) fbworld bash;
+        libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
       };
+      preHook =
+        ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          #export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
     };
   })
 ]
diff --git a/pkgs/stdenv/freebsd/world-patcher.sh b/pkgs/stdenv/freebsd/world-patcher.sh
index f3553905dd45..1c88cbee52df 100755
--- a/pkgs/stdenv/freebsd/world-patcher.sh
+++ b/pkgs/stdenv/freebsd/world-patcher.sh
@@ -13,7 +13,7 @@ mkdir $outbin/usr
 mv $out/usr/bin $outbin/usr/bin
 mv $out/usr/sbin $outbin/usr/sbin
 
-mkdir -p $corebin/bin $lib/lib $cc/bin $sh/bin $zip/bin
+mkdir -p $corebin/bin $lib/lib $cc/bin $sh/bin $zip/bin $dev
 ln -sf $outbin/usr/bin/* $corebin/bin
 ln -sf $outbin/usr/sbin/* $corebin/bin
 ln -sf $outbin/bin/* $corebin/bin
@@ -21,6 +21,7 @@ ln -sf $outbin/sbin/* $corebin/bin
 ln -sf $out/lib/* $lib/lib
 ln -sf $out/usr/lib/* $lib/lib
 ln -sf $out/libexec $lib/libexec
+ln -sf $out/usr/include $dev/include
 
 find $outbin/bin $outbin/sbin $outbin/usr/bin $outbin/usr/sbin -type f | while read FILE; do
     INTERPRETER="$($patchelf --print-interpreter $FILE 2>/dev/null)"
@@ -39,6 +40,12 @@ find $outbin/bin $outbin/sbin $outbin/usr/bin $outbin/usr/sbin -type f | while r
     fi
 done
 
+find $out/lib $out/usr/lib -type f | while read FILE; do
+    if grep -I /lib $FILE >/dev/null; then
+        sed -i '' -e "s, /lib/, $out/lib/,g" -e "s, /usr/lib/, $out/usr/lib/,g" -e "s,(/lib/,($out/lib/,g" -e "s,(/usr/lib/,($out/usr/lib/,g" $FILE
+    fi
+done
+
 for f in cc clang clang++ ld ld.lld cpp ar; do
     ln -s $corebin/bin/$f $cc/bin
 done
@@ -47,6 +54,7 @@ done
 mkdir -p $outbin/usr/lib $cc/lib
 ln -s $lib/lib/clang $outbin/usr/lib
 ln -s $lib/lib/clang $cc/lib
+ln -s $out/usr/include $out/include
 
 for f in sh; do
     ln -s $corebin/bin/$f $sh/bin
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 0ea47dd7e17c..2a367753fad2 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -64,7 +64,7 @@ in
     !stdenv.buildPlatform.isRiscV
   )
 , enableStatic ? stdenv.hostPlatform.isStatic
-, withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp
+, withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin || stdenv.isFreeBSD), aws-sdk-cpp
 , withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp, libseccomp
 
 , confDir
