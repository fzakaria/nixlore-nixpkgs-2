From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] txr: cosmetic patch
Date: Sat, 29 Apr 2023 12:01:56 +0000
Message-ID: <228910.patch.53e49baccace@nixpkgs.nixlore.dev>
In-Reply-To: <228910@nixpkgs.nixlore.dev>
References: <228910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228910/commits/53e49baccace6050b72ec9713904e1b04449fd86
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rewrite input set
- Remove nested `with lib`
---
 pkgs/tools/text/txr/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/text/txr/default.nix b/pkgs/tools/text/txr/default.nix
index 6634ba136ddb..a920e0b1f8ad 100644
--- a/pkgs/tools/text/txr/default.nix
+++ b/pkgs/tools/text/txr/default.nix
@@ -1,8 +1,8 @@
-{ lib,
-  stdenv,
-  fetchurl,
-  coreutils,
-  libffi,
+{ lib
+, stdenv
+, fetchurl
+, coreutils
+, libffi
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm ${disabledTests}
   '';
 
-  # TODO: ship vim plugin separately?
   postInstall = ''
     mkdir -p $out/share/vim-plugins/txr/{syntax,ftdetect}
 
@@ -53,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/vim-plugins/txr $out/share/nvim/site
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://nongnu.org/txr";
     description = "An Original, New Programming Language for Convenient Data Munging";
     longDescription = ''
@@ -67,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
       application development in a wide range of areas.
     '';
     changelog = "https://www.kylheku.com/cgit/txr/tree/RELNOTES?h=txr-${finalAttrs.version}";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ AndersonTorres dtzWill ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
