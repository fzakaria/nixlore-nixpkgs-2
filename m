From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: fix cross compilation for armv7l
Date: Wed, 08 Mar 2023 19:46:50 +0000
Message-ID: <220204.patch.10af55134640@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204/commits/10af551346409b0f12a166a714ee060c454b0ba1
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v8 library supports only limited number of build platforms based on
the host architecture. The rule there is the bitness (the mixing of
32bit and 64bit architectures seems to be in most cases disallowed).
Thus this adds usage of the emulator of the host platform and builds
tools for that.
---
 pkgs/development/web/nodejs/nodejs.nix | 33 +++++++++++++++++++-------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index b4e6dbcc0e6b..46027f0bdcd2 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, util-linux, http-parser, bash
+{ lib, stdenv, fetchurl, fetchpatch2, openssl, python, zlib, libuv, http-parser, bash
 , pkg-config, which, buildPackages
 # for `.pkgs` attribute
 , callPackage
@@ -6,7 +6,7 @@
 , writeScript, coreutils, gnugrep, jq, curl, common-updater-scripts, nix, runtimeShell
 , gnupg
 , darwin, xcbuild
-, procps, icu
+, icu
 , installShellFiles
 }:
 
@@ -60,8 +60,6 @@ let
       NIX_CFLAGS_COMPILE = "-D__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__=101300";
     };
 
-    depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib icu ];
-
     # NB: technically, we do not need bash in build inputs since all scripts are
     # wrappers over the corresponding JS scripts. There are some packages though
     # that use bash wrappers, e.g. polaris-web.
@@ -105,7 +103,7 @@ let
     dontDisableStatic = true;
 
     configureScript = writeScript "nodejs-configure" ''
-      export CC_host="$CC_FOR_BUILD" CXX_host="$CXX_FOR_BUILD"
+      export CC_host="$CC" CXX_host="$CXX"
       exec ${python.executable} configure.py "$@"
     '';
 
@@ -129,7 +127,24 @@ let
 
     pos = builtins.unsafeGetAttrPos "version" args;
 
-    inherit patches;
+    patches = patches ++ [
+      (fetchpatch2 {
+        name = "add-qemu-wrapper-support.patch";
+        url = "https://github.com/buildroot/buildroot/raw/ecf060a2ff93626fb5fbe1c52b8d42b6ee0fbb5b/package/nodejs/nodejs-src/0001-add-qemu-wrapper-support.patch";
+        hash = "sha256-c6LY2c4JLuUwSIMvX/vbuUKPsDy0Uk/knW0Xnb4O6RY=";
+      })
+    ];
+
+    postPatch = ''
+      sed -i "s%@MAYBE_WRAPPER@%'<(PRODUCT_DIR)/v8-wrapper',%g" node.gyp
+      sed -i "s%@MAYBE_WRAPPER@%'<(PRODUCT_DIR)/v8-wrapper',%g" tools/v8_gypfiles/v8.gyp
+      mkdir -p out/Release
+      cat > out/Release/v8-wrapper << "EOF"
+      #!${buildPackages.bash}/bin/sh
+      ${stdenv.hostPlatform.emulator buildPackages} "$@"
+      EOF
+      chmod +x out/Release/v8-wrapper
+    '';
 
     doCheck = lib.versionAtLeast version "16"; # some tests fail on v14
 
@@ -180,14 +195,14 @@ let
       pushd out/Release/obj.target
       find . -path "./torque_*/**/*.o" -or -path "./v8*/**/*.o" | sort -u >files
       ${if stdenv.buildPlatform.isGnu then ''
-        ar -cqs $libv8/lib/libv8.a @files
+        $AR -cqs $libv8/lib/libv8.a @files
       '' else ''
         # llvm-ar supports response files, so take advantage of it if it’s available.
         if [ "$(basename $(readlink -f $(command -v ar)))" = "llvm-ar" ]; then
-          ar -cqs $libv8/lib/libv8.a @files
+          $AR -cqs $libv8/lib/libv8.a @files
         else
           cat files | while read -r file; do
-            ar -cqS $libv8/lib/libv8.a $file
+            $AR -cqS $libv8/lib/libv8.a $file
           done
         fi
       ''}
