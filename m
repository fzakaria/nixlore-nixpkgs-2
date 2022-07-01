From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] spidermonkey_*: follow review remarks
Date: Fri, 01 Jul 2022 17:02:46 +0000
Message-ID: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822/commits/78c990c41186b9253594048bf8279e95cc056be5
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/spidermonkey/common.nix      | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 50fea3a21a14..8c04055237c6 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -7,6 +7,7 @@
 , fetchpatch
 
 # build time
+, bash
 , buildPackages
 , cargo
 , m4
@@ -66,12 +67,11 @@ stdenv.mkDerivation (finalAttrs: rec {
   setOutputFlags = false; # Configure script only understands --includedir
 
   nativeBuildInputs = [
+    bash
     cargo
     m4
     perl
     pkg-config
-    # 78 requires python up to 3.9
-    (if lib.versionOlder version "91" then python39 else python3)
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
@@ -79,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: rec {
   ] ++ lib.optionals (lib.versionOlder version "91") [
     autoconf213
     yasm # to buid icu? seems weird
+    python39 # 78 requires python up to 3.9
+  ] ++ lib.optionals (lib.versionAtLeast version "91") [
+    python3
   ] ++ lib.optionals stdenv.isDarwin [
     xcbuild
     libobjc
@@ -86,35 +89,36 @@ stdenv.mkDerivation (finalAttrs: rec {
   ];
 
   buildInputs = [
-    (if lib.versionOlder version "91" then icu67 else icu)
+    libiconv
     nspr
     readline
     zlib
+  ] ++ lib.optionals (lib.versionOlder version "91") [
+    icu67
+  ] ++ lib.optionals (lib.versionAtLeast version "91") [
+    icu
   ];
 
-  preConfigure = ''
-    ${lib.optionalString (lib.versionOlder version "91") ''
+  preConfigure = lib.optionalString (lib.versionOlder version "91") ''
     export CXXFLAGS="-fpermissive"
-    ''}
+  '' + ''
     export LIBXUL_DIST=$out
     export PYTHON="${buildPackages.python3.interpreter}"
-
-    ${lib.optionalString (lib.versionAtLeast version "91") ''
+  '' + lib.optionalString (lib.versionAtLeast version "91") ''
     export M4=m4
     export AWK=awk
     export AS=$CC
     export AC_MACRODIR=$PWD/build/autoconf/
 
     pushd js/src
-    sh ../../build/autoconf/autoconf.sh --localdir=$PWD configure.in > configure
+    ${bash}/bin/bash ../../build/autoconf/autoconf.sh --localdir=$PWD configure.in > configure
     chmod +x configure
     popd
-    ''}
-
+  '' + ''
     # We can't build in js/src/, so create a build dir
     mkdir obj
     cd obj/
-    configureScript=../js/src/configure
+    export configureScript=../js/src/configure
   '';
 
   configureFlags = [
