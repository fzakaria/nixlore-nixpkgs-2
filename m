From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] spirv-llvm-translator: add a version test for `llvm-spirv`
Date: Sat, 28 Jan 2023 18:42:06 +0000
Message-ID: <213202.patch.96de86130a5c@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202/commits/96de86130a5c9fb33d255ff0f7a033528ab232da
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hopefully this will catch issues like the macOS rpath problem
---
 .../compilers/spirv-llvm-translator/default.nix       | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 893fd3d373e6..236749fb1aab 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -6,6 +6,7 @@
 , llvm
 , spirv-headers
 , spirv-tools
+, testers
 }:
 
 let
@@ -30,7 +31,7 @@ let
       hash = "sha256-NoIoa20+2sH41rEnr8lsMhtfesrtdPINiXtUnxYVm8s=";
     } else throw "Incompatible LLVM version.";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "SPIRV-LLVM-Translator";
   inherit (branch) version;
 
@@ -75,11 +76,17 @@ stdenv.mkDerivation {
     done
   '';
 
+  passthru.tests.version = with finalAttrs; testers.testVersion {
+    package = finalPackage;
+    version = llvm.version;
+  };
+
   meta = with lib; {
     homepage    = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator";
     description = "A tool and a library for bi-directional translation between SPIR-V and LLVM IR";
     license     = licenses.ncsa;
     platforms   = platforms.unix;
     maintainers = with maintainers; [ gloaming ];
+    mainProgram = "llvm-spirv";
   };
-}
+})
