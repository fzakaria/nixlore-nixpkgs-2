From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gnatboot: replace lzma with xz (lzma is aliased to xz) and fix a typo in nativeBuildInputs
Date: Mon, 13 Jun 2022 23:00:40 +0000
Message-ID: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579/commits/4b29b4965423c49b8df4b2c83b3d4f62494c0c41
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethin Probst <harlydavidsen@gmail.com>
---
 pkgs/development/compilers/gnatboot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
index 87bec1cd5943..b7fb8463d9cb 100644
--- a/pkgs/development/compilers/gnatboot/default.nix
+++ b/pkgs/development/compilers/gnatboot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, autoPatchelfHook, fetchzip, lzma, ncurses5, readline, gmp, mpfr
+{ stdenv, lib, autoPatchelfHook, fetchzip, xz, ncurses5, readline, gmp, mpfr
 , expat, libipt, zlib, dejagnu, sourceHighlight, python3, elfutils, guile, glibc
 }:
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=";
   };
 
-  NativeBuildInputs = [
+  nativeBuildInputs = [
     autoPatchelfHook
     dejagnu
     elfutils
@@ -20,12 +20,12 @@ stdenv.mkDerivation rec {
     gmp
     guile
     libipt
-    lzma
     mpfr
     ncurses5
     python3
     readline
     sourceHighlight
+    xz
     zlib
   ];
 
