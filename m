From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stegsolve: more precise license
Date: Wed, 19 Jul 2023 06:07:11 +0000
Message-ID: <244279.patch.8c7898a108fa@nixpkgs.nixlore.dev>
In-Reply-To: <244279@nixpkgs.nixlore.dev>
References: <244279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244279/commits/8c7898a108fa5a6a2daf3acee38f05b66833a53b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/stegsolve/default.nix | 30 ++++++++++++++++-------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/graphics/stegsolve/default.nix b/pkgs/tools/graphics/stegsolve/default.nix
index 56ad908d41a2..3f147ab0deca 100644
--- a/pkgs/tools/graphics/stegsolve/default.nix
+++ b/pkgs/tools/graphics/stegsolve/default.nix
@@ -1,12 +1,19 @@
-{ lib, stdenv, fetchurl, jre, makeWrapper, copyDesktopItems, makeDesktopItem }:
-
-stdenv.mkDerivation rec {
+{ lib
+, stdenvNoCC
+, fetchurl
+, jre
+, makeWrapper
+, copyDesktopItems
+, makeDesktopItem
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stegsolve";
   version = "1.3";
 
   src = fetchurl {
     # No versioned binary is published :(
-    url = "http://www.caesum.com/handbook/Stegsolve.jar";
+    url = "https://web.archive.org/web/20230319054116if_/http://www.caesum.com/handbook/Stegsolve.jar";
     sha256 = "0np5zb28sg6yzkp1vic80pm8iiaamvjpbf5dxmi9kwvqcrh4jyq0";
   };
 
@@ -15,10 +22,10 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       type = "Application";
-      name = pname;
+      name = finalAttrs.pname;
       desktopName = "Stegsolve";
       comment = "A steganographic image analyzer, solver and data extractor for challanges";
-      exec = pname;
+      exec = finalAttrs.pname;
       categories = [ "Graphics" ];
     })
   ];
@@ -38,10 +45,15 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A steganographic image analyzer, solver and data extractor for challanges";
-    homepage = "http://www.caesum.com/handbook/stego.htm";
+    homepage = "https://www.wechall.net/forum/show/thread/527/Stegsolve_1.3/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.unfree;
+    license = {
+      fullName = "Cronos License";
+      url = "http://www.caesum.com/legal.php";
+      free = false;
+      redistributable = true;
+    };
     maintainers = with maintainers; [ emilytrau ];
     platforms = platforms.all;
   };
-}
+})
