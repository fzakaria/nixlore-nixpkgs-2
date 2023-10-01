From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] llvmPackages_rocm: add big-parallel for clang-unwrapped, clang-tools-extra, and mlir
Date: Sun, 01 Oct 2023 04:12:04 +0000
Message-ID: <258328.patch.95768ef3b680@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328/commits/95768ef3b680afbb54aa01dee19d87c79a50ff20
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/rocm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
index be2b7e4de375..045fcdae4803 100644
--- a/pkgs/development/compilers/llvm/rocm/default.nix
+++ b/pkgs/development/compilers/llvm/rocm/default.nix
@@ -72,6 +72,8 @@ let
     extraPostInstall = ''
       mv bin/clang-tblgen $out/bin
     '';
+
+    requiredSystemFeatures = [ "big-parallel" ];
   };
 
   lld = callPackage ./llvm.nix rec {
@@ -437,6 +439,8 @@ in rec {
       # Cleanup empty directories
       find $out -type d -empty -delete
     '';
+
+    requiredSystemFeatures = [ "big-parallel" ];
   };
 
   # Projects
@@ -549,6 +553,7 @@ in rec {
     '';
 
     checkTargets = [ "check-${targetName}" ];
+    requiredSystemFeatures = [ "big-parallel" ];
   };
 
   polly = callPackage ./llvm.nix rec {
