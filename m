From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cc-wrapper: introduce do not wrap
Date: Fri, 14 Apr 2023 12:33:20 +0000
Message-ID: <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/e7791218dcb0d4aa3642f9518563510bdf87203b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     | 23 +++++++++++++------
 .../development/compilers/llvm/15/default.nix |  2 ++
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index ab7d3b7bbd8c..41d5463fa741 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -18,6 +18,9 @@
 , buildPackages ? {}
 , libcxx ? null
 , grossHackForStagingNext ? false
+# It is sometimes useful to expose naked binaries in the standard "wrapped" format.
+# For UEFI for example.
+, dontWrap ? false
 
 # Whether or not to add `-B` and `-L` to `nix-support/cc-{c,ld}flags`
 , useCcForLibs ?
@@ -235,27 +238,31 @@ stdenv.mkDerivation {
     # We export environment variables pointing to the wrapped nonstandard
     # cmds, lest some lousy configure script use those to guess compiler
     # version.
-    + ''
+    +
+    (let
+      conditionalWrap = dst: src: if dontWrap then "ln -s $ccPath/${src} $out/bin/${dst}" else "wrap ${dst} $wrapper $ccPath/${src}";
+    in
+    ''
       export named_cc=${targetPrefix}cc
       export named_cxx=${targetPrefix}c++
 
       if [ -e $ccPath/${targetPrefix}gcc ]; then
-        wrap ${targetPrefix}gcc $wrapper $ccPath/${targetPrefix}gcc
+        ${conditionalWrap "${targetPrefix}gcc" "${targetPrefix}gcc"}
         ln -s ${targetPrefix}gcc $out/bin/${targetPrefix}cc
         export named_cc=${targetPrefix}gcc
         export named_cxx=${targetPrefix}g++
       elif [ -e $ccPath/clang ]; then
-        wrap ${targetPrefix}clang $wrapper $ccPath/clang
+        ${conditionalWrap "${targetPrefix}clang" "clang"}
         ln -s ${targetPrefix}clang $out/bin/${targetPrefix}cc
         export named_cc=${targetPrefix}clang
         export named_cxx=${targetPrefix}clang++
       fi
 
       if [ -e $ccPath/${targetPrefix}g++ ]; then
-        wrap ${targetPrefix}g++ $wrapper $ccPath/${targetPrefix}g++
+        ${conditionalWrap "${targetPrefix}g++" "${targetPrefix}g++"}
         ln -s ${targetPrefix}g++ $out/bin/${targetPrefix}c++
       elif [ -e $ccPath/clang++ ]; then
-        wrap ${targetPrefix}clang++ $wrapper $ccPath/clang++
+        ${conditionalWrap "${targetPrefix}clang++" "clang++"}
         ln -s ${targetPrefix}clang++ $out/bin/${targetPrefix}c++
       fi
 
@@ -264,7 +271,7 @@ stdenv.mkDerivation {
       elif [ -e $ccPath/cpp ]; then
         wrap ${targetPrefix}cpp $wrapper $ccPath/cpp
       fi
-    ''
+    '')
 
     # No need to wrap gnat, gnatkr, gnatname or gnatprep; we can just symlink them in
     + optionalString cc.langAda or false ''
@@ -474,7 +481,7 @@ stdenv.mkDerivation {
     ## Hardening support
     ##
     + ''
-      export hardening_unsupported_flags="${builtins.concatStringsSep " " ((cc.hardeningUnsupportedFlags or []) ++ lib.optional targetPlatform.isUefi "pic") /* TODO: where should this go? */}"
+      export hardening_unsupported_flags="${builtins.concatStringsSep " " ((cc.hardeningUnsupportedFlags or []))}"
     ''
 
     # Machine flags. These are necessary to support
@@ -542,6 +549,8 @@ stdenv.mkDerivation {
       hardening_unsupported_flags+=" stackprotector fortify pie pic"
     '' + optionalString targetPlatform.isMicroBlaze ''
       hardening_unsupported_flags+=" stackprotector"
+    '' + optionalString targetPlatform.isUefi ''
+      hardening_unsupported_flags+=" pic"
     ''
 
     + optionalString (libc != null && targetPlatform.isAvr) ''
diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index ce06149e62c1..8c6759e636f3 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -232,6 +232,7 @@ in let
           (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
           "-lunwind"
         ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
+      dontWrap = stdenv.targetPlatform.isUefi;
     };
 
     clangNoLibcxx = wrapCCWith rec {
@@ -261,6 +262,7 @@ in let
         "-rtlib=compiler-rt"
         "-B${targetLlvmLibraries.compiler-rt}/lib"
       ];
+      dontWrap = stdenv.targetPlatform.isUefi;
     };
 
     clangNoCompilerRt = wrapCCWith rec {
