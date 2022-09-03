From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wasmedge: fix build on darwin
Date: Sat, 03 Sep 2022 09:27:53 +0000
Message-ID: <189568.patch.753308d14b75@nixpkgs.nixlore.dev>
In-Reply-To: <189568@nixpkgs.nixlore.dev>
References: <189568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189568/commits/753308d14b756c21f009aada7564878099cc61f1
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 13 ++++++++-----
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index f2a4863ecbca..fb76025e5d44 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -5,6 +5,7 @@
 , cmake
 , gtest
 , spdlog
+, CoreServices
 }:
 
 llvmPackages.stdenv.mkDerivation rec {
@@ -18,11 +19,13 @@ llvmPackages.stdenv.mkDerivation rec {
     sha256 = "sha256-SJi8CV0sa+g+Ngvdw8+SxV3kHqoiKBhYUwDLZM4+jX0=";
   };
 
-  buildInputs = [
-    boost
-    spdlog
-    llvmPackages.llvm
-  ];
+  buildInputs =
+    [
+      boost
+      spdlog
+      llvmPackages.llvm
+    ]
+    ++ lib.optionals llvmPackages.stdenv.isDarwin [ CoreServices ];
 
   nativeBuildInputs = [ cmake llvmPackages.lld ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82f2c598389e..8d18bac28fc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11999,6 +11999,7 @@ with pkgs;
 
   wasmedge = callPackage ../development/tools/wasmedge {
     llvmPackages = llvmPackages_12;
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
   welkin = callPackage ../tools/graphics/welkin {};
