From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: Fix clang / llvm build with optimizations
Date: Fri, 13 Nov 2020 15:23:57 +0000
Message-ID: <103715.patch.19689a7faddd@nixpkgs.nixlore.dev>
In-Reply-To: <103715@nixpkgs.nixlore.dev>
References: <103715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103715/commits/19689a7faddd96b3e48afc3d6bc38e6386691095
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 7a2a79b8cfed..25190c0ac088 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -64,9 +64,6 @@ assert bluezSupport -> bluez != null;
 
 assert mimetypesSupport -> mime-types != null;
 
-assert lib.assertMsg (enableOptimizations -> (!stdenv.cc.isClang))
-  "Optimizations with clang are not supported. configure: error: llvm-profdata is required for a --enable-optimizations build but could not be found.";
-
 assert lib.assertMsg (reproducibleBuild -> stripBytecode)
   "Deterministic builds require stripping bytecode.";
 
@@ -109,11 +106,14 @@ let
     autoconf-archive # needed for AX_CHECK_COMPILE_FLAG
   ] ++ [
     nukeReferences
+    buildPackages.which
   ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     buildPackages.stdenv.cc
     pythonForBuild
   ] ++ optionals (stdenv.cc.isClang && enableLTO) [
     stdenv.cc.cc.libllvm.out
+  ] ++ optionals (stdenv.cc.isClang && enableOptimizations) [
+    stdenv.cc.cc.libllvm
   ];
 
   buildInputs = filter (p: p != null) ([
