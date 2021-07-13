From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Tue, 13 Jul 2021 20:16:47 +0000
Message-ID: <130127.patch.d83b9212503c@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127/commits/d83b9212503cbebdde691170f2dbc8d7705155ce
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../spirv-llvm-translator/default.nix         | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index e4549a7d65d7..6d9fde1a7acd 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -1,33 +1,36 @@
-{ lib, stdenv
+{ lib
 , fetchFromGitHub
 , cmake
-, pkg-config
-
 , lit
-, llvm_8
+, llvmPackages_12
 }:
 
-stdenv.mkDerivation rec {
-  pname = "SPIRV-LLVM-Translator";
-  version = "8.0.1-2";
+llvmPackages_12.stdenv.mkDerivation rec {
+  pname = "spirv-llvm-translator";
+  version = "12.0.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-LLVM-Translator";
     rev = "v${version}";
-    sha256 = "0hxalc3fkliqs61hpr97phbm3qsx4b8vgnlg30aimzr6aas403r5";
+    sha256 = "0d6v7h00z7ipcn2qlidma2fs5ywf85ji1k6gskw2mh5szwggcajg";
   };
 
-  nativeBuildInputs = [ pkg-config cmake llvm_8.dev ];
+  nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ llvm_8 ];
+  buildInputs = [ llvmPackages_12.llvm ];
 
   checkInputs = [ lit ];
 
-  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=ON" ];
+  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=ON"
+                 "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
+               ];
+  # also make `llvm-spirv`
+  postBuild = "make llvm-spirv";
+
+  doCheck = true;
 
-  # FIXME: CMake tries to run "/llvm-lit" which of course doesn't exist
-  doCheck = false;
+  postInstall = "install -Dm755 tools/llvm-spirv/llvm-spirv -t ${placeholder "out"}/bin";
 
   meta = with lib; {
     homepage    = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator";
