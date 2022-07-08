From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibletime: 3.0.2 -> 3.0.3
Date: Fri, 08 Jul 2022 01:52:13 +0000
Message-ID: <180606.patch.8344ddaf4558@nixpkgs.nixlore.dev>
In-Reply-To: <180606@nixpkgs.nixlore.dev>
References: <180606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180606/commits/8344ddaf455818e2acfb5a9bf6114f8508c38fab
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bibletime/default.nix | 21 ++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/bibletime/default.nix b/pkgs/applications/misc/bibletime/default.nix
index b08c418e1e08..f5b027a9b2de 100644
--- a/pkgs/applications/misc/bibletime/default.nix
+++ b/pkgs/applications/misc/bibletime/default.nix
@@ -1,4 +1,5 @@
-{ lib, mkDerivation
+{ lib
+, stdenv
 , fetchFromGitHub
 , cmake
 , docbook_xml_dtd_45
@@ -14,15 +15,15 @@
 , sword
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bibletime";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "bibletime";
-    repo = "bibletime";
-    rev = "v${version}";
-    hash = "sha256-8X5LkquALFnG0yRayZYjeymHDcOzINBv0MXeVBsOnfI=";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4O8F5/EyoJFJBEWOAs9lzN3TKuu/CEdKfPaOF8gNqps=";
   };
 
   nativeBuildInputs = [
@@ -55,10 +56,10 @@ mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "A powerful cross platform Bible study tool";
     homepage = "http://www.bibletime.info/";
-    platforms = platforms.linux;
+    description = "A powerful cross platform Bible study tool";
     license = licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.linux;
   };
-}
+})
