From: "JuJulius-Pepperwood" <118316028+JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fortune: Revert add an option to let user use offensive
Date: Tue, 15 Nov 2022 22:54:26 +0000
Message-ID: <201391.patch.4230d5a230a5@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391/commits/4230d5a230a5ddaf6480aed4a167521b168ac041
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bf09f6c83afefd3c2dae00eeec0802644ceb7456.

There is no reason for nixpkgs to enable racism. If someone wants
this, overlays exist. No one is preventing anyone from using their
computer to do whatever they want, but maybe nixpkgs doesn't need a
flag that makes fortune print swastikas.
---
 pkgs/tools/misc/fortune/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index e82b13d12c65..f3febd3d4a32 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cmake, recode, perl, withOffensive ? false }:
+{ lib, stdenv, fetchurl, cmake, recode, perl }:
 
 stdenv.mkDerivation rec {
   pname = "fortune-mod";
@@ -17,7 +17,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DLOCALDIR=${placeholder "out"}/share/fortunes"
-  ] ++ lib.optional (!withOffensive) "-DNO_OFFENSIVE=true";
+    "-DNO_OFFENSIVE=true"
+  ]
 
   patches = [ (builtins.toFile "not-a-game.patch" ''
     diff --git a/CMakeLists.txt b/CMakeLists.txt
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     --
   '') ];
 
-  postFixup = lib.optionalString (!withOffensive) ''
+  postFixup = ''
     rm -f $out/share/fortunes/men-women*
   '';
 
