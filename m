From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: use buildGoModule
Date: Sat, 04 Jun 2022 06:58:28 +0000
Message-ID: <176202.patch.09ca1c30df3d@nixpkgs.nixlore.dev>
In-Reply-To: <176202@nixpkgs.nixlore.dev>
References: <176202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176202/commits/09ca1c30df3d10b41dcaea6e89db68c33fdb6e37
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wallutils/default.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
index d7c37bb2742b..c7bee685a983 100644
--- a/pkgs/tools/graphics/wallutils/default.nix
+++ b/pkgs/tools/graphics/wallutils/default.nix
@@ -1,9 +1,17 @@
-{ buildGoPackage, fetchFromGitHub, lib
+{ buildGoModule
+, fetchFromGitHub
+, lib
 , pkg-config
-, wayland, libX11, xbitmaps, libXcursor, libXmu, libXpm, libheif
+, wayland
+, libX11
+, xbitmaps
+, libXcursor
+, libXmu
+, libXpm
+, libheif
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "wallutils";
   version = "5.10.0";
 
@@ -14,7 +22,7 @@ buildGoPackage rec {
     sha256 = "1phlkpy8kg4ai2xmachpbbxvl8fga9hqqbad2a2121yl60709l1k";
   };
 
-  goPackagePath = "github.com/xyproto/wallutils";
+  vendorSha256 = null;
 
   patches = [ ./lscollection-Add-NixOS-paths-to-DefaultWallpaperDirectories.patch ];
 
@@ -26,9 +34,14 @@ buildGoPackage rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ wayland libX11 xbitmaps libXcursor libXmu libXpm libheif ];
 
+  ldflags = [ "-s" "-w" ];
+
+  # Disable tests require desktop environment
+  doCheck = false;
+
   meta = with lib; {
     description = "Utilities for handling monitors, resolutions, and (timed) wallpapers";
-    inherit (src.meta) homepage;
+    homepage = https://github.com/xyproto/wallutils;
     license = licenses.mit;
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
