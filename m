From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] refactor a little bit
Date: Tue, 02 Aug 2022 11:42:50 +0000
Message-ID: <184801.patch.498994b3b5a6@nixpkgs.nixlore.dev>
In-Reply-To: <184801@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801/commits/498994b3b5a6f7379ad070c2e397036060da5761
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix             | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index 0c7b2fc249c1..43357e9ff7a4 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -1,12 +1,12 @@
 { lib
 , fetchFromGitHub
-, llvmPackages_12
+, llvmPackages
 , boost
 , cmake
 , gtest
 , spdlog
 }:
-llvmPackages_12.stdenv.mkDerivation rec {
+llvmPackages.stdenv.mkDerivation rec {
   pname = "wasmedge";
   version = "0.10.1";
 
@@ -20,10 +20,10 @@ llvmPackages_12.stdenv.mkDerivation rec {
   buildInputs = [
     boost
     spdlog
-    llvmPackages_12.llvm
+    llvmPackages.llvm
   ];
 
-  nativeBuildInputs = [ cmake llvmPackages_12.lld ];
+  nativeBuildInputs = [ cmake llvmPackages.lld ];
 
   checkInputs = [ gtest ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6821512c8c4..73cbb70502a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11689,7 +11689,9 @@ with pkgs;
     nodejs = nodejs_latest;
   };
 
-  wasmedge = callPackage ../development/tools/wasmedge { };
+  wasmedge = callPackage ../development/tools/wasmedge { 
+    llvmPackages = llvmPackages_12;
+  };
 
   welkin = callPackage ../tools/graphics/welkin {};
 
