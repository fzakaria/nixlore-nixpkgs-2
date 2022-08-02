From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] use llvm_11 for compiling wasmedge with AOT
Date: Tue, 02 Aug 2022 11:42:48 +0000
Message-ID: <184801.patch.f1333c112e7f@nixpkgs.nixlore.dev>
In-Reply-To: <184801@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801/commits/f1333c112e7f8666cc11b1b16fdb867dc07c5a4a
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 31 +++++++++++----------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index 13cb28d7ace7..f757cb785c9f 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -1,13 +1,12 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  llvm_12,
-  lld,
-  boost,
-  cmake,
-  gtest,
-  spdlog,
+{ lib
+, stdenv
+, fetchFromGitHub
+, llvm_11
+, boost
+, cmake
+, lld
+, gtest
+, spdlog
 }:
 stdenv.mkDerivation rec {
   pname = "wasmedge";
@@ -22,21 +21,23 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boost
-    llvm_12
+    spdlog
+    llvm_11
   ];
 
-  nativeBuildInputs = [cmake lld boost gtest spdlog];
+  nativeBuildInputs = [ cmake lld ];
+
+  checkInputs = [ gtest ];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
     "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
-    "-DWASMEDGE_BUILD_AOT_RUNTIME=OFF" # Fails otherwise
   ];
 
   meta = with lib; {
     homepage = "https://wasmedge.org/";
-    license = with licenses; [asl20];
+    license = with licenses; [ asl20 ];
     description = "A lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
-    maintainers = with maintainers; [dit7ya];
+    maintainers = with maintainers; [ dit7ya ];
   };
 }
