From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] use llvmPackages_12 for stdenv, llvm, and lld
Date: Tue, 02 Aug 2022 11:42:49 +0000
Message-ID: <184801.patch.540e021ba4bd@nixpkgs.nixlore.dev>
In-Reply-To: <184801@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801/commits/540e021ba4bdeb00f1700d8d2798c21f6b7eec81
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index f757cb785c9f..0c7b2fc249c1 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -1,14 +1,12 @@
 { lib
-, stdenv
 , fetchFromGitHub
-, llvm_11
+, llvmPackages_12
 , boost
 , cmake
-, lld
 , gtest
 , spdlog
 }:
-stdenv.mkDerivation rec {
+llvmPackages_12.stdenv.mkDerivation rec {
   pname = "wasmedge";
   version = "0.10.1";
 
@@ -22,10 +20,10 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost
     spdlog
-    llvm_11
+    llvmPackages_12.llvm
   ];
 
-  nativeBuildInputs = [ cmake lld ];
+  nativeBuildInputs = [ cmake llvmPackages_12.lld ];
 
   checkInputs = [ gtest ];
 
