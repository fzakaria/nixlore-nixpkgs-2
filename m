From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 15:44:26 +0000
Message-ID: <237780.patch.1a7b73656ea0@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780/commits/1a7b73656ea0e0bbc045c4fc358342103ca0f2b7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there's a bug in this version of GCC that prevents it from
building unless the ABI is explicitly specified in the triple or -mabi.
No other GCC versions in Nixpkgs are affected.
---
 pkgs/development/compilers/gcc/12/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index f0886f862c97..b58887fc7108 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -345,6 +345,9 @@ lib.pipe (stdenv.mkDerivation ({
       platforms
       maintainers
     ;
+    broken = stdenv.targetPlatform.isMips64 &&
+             stdenv.targetPlatform.parsed.abi.name == "gnu" &&
+             !(stdenv.targetPlatform.gcc ? abi);
   };
 }
 
@@ -359,4 +362,3 @@ lib.pipe (stdenv.mkDerivation ({
   (callPackage ../common/libgcc.nix   { inherit langC langCC langJit; })
   (callPackage ../common/checksum.nix { inherit langC langCC; })
 ]
-
