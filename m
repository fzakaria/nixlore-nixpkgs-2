From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] newsflash: remove xdg-utils
Date: Fri, 30 Sep 2022 20:32:54 +0000
Message-ID: <193764.patch.be8a81a3887f@nixpkgs.nixlore.dev>
In-Reply-To: <193764@nixpkgs.nixlore.dev>
References: <193764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193764/commits/be8a81a3887ff76185d36c4196fdba99fb9db096
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Links are now handled through org.freedesktop.portal.OpenURI
---
 .../networking/feedreaders/newsflash/default.nix          | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index 0bf2c39e957e..57d77f5b19c0 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -17,7 +17,6 @@
 , glib-networking
 , librsvg
 , gst_all_1
-, xdg-utils
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -88,13 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-bad
   ]);
 
-  preFixup = ''
-    gappsWrapperArgs+=(--suffix PATH : "${lib.makeBinPath [
-      # Open links in browser
-      xdg-utils
-    ]}")
-  '';
-
   meta = with lib; {
     description = "A modern feed reader designed for the GNOME desktop";
     homepage = "https://gitlab.com/news-flash/news_flash_gtk";
