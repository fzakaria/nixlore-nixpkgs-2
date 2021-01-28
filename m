From: "TilCreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libclc: remove clang from buildInputs
Date: Thu, 28 Jan 2021 22:40:37 +0000
Message-ID: <111065.patch.5d0328b66182@nixpkgs.nixlore.dev>
In-Reply-To: <111065@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065/commits/5d0328b6618219a60bc297d4a37f2c3a6bfdae3f
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libclc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
index 7dac2c2122b2..ea0391fda8d0 100644
--- a/pkgs/development/libraries/libclc/default.nix
+++ b/pkgs/development/libraries/libclc/default.nix
@@ -2,7 +2,6 @@
 
 let
   llvm = llvmPackages.llvm;
-  clang = llvmPackages.clang;
   clang-unwrapped = llvmPackages.clang-unwrapped;
 in
 
@@ -24,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ninja python3 ];
-  buildInputs = [ llvm clang clang-unwrapped ];
+  buildInputs = [ llvm clang-unwrapped ];
   enableParallelBuilding = true;
 
   meta = with lib; {
