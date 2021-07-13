From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/development/compilers/spirv-llvm-translator/default.nix
Date: Tue, 13 Jul 2021 20:16:50 +0000
Message-ID: <130127.patch.46fa406dd6c6@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127/commits/46fa406dd6c6daee61ae73bdfdfd7e03e14c6372
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../compilers/spirv-llvm-translator/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index ff8ed79455c4..59349373fe3d 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -22,9 +22,10 @@ llvmPackages_12.stdenv.mkDerivation rec {
 
   checkInputs = [ lit ];
 
-  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=ON"
-                 "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
-               ];
+  cmakeFlags = [
+    "-DLLVM_INCLUDE_TESTS=ON"
+    "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
+  ];
   # also make `llvm-spirv`
   postBuild = "make llvm-spirv";
 
