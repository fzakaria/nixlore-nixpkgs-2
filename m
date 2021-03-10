From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] jellyfin-mpv-shim: 1.8.1 -> 1.9.0
Date: Wed, 10 Mar 2021 13:00:34 +0000
Message-ID: <115767.patch.d123a3b7c261@nixpkgs.nixlore.dev>
In-Reply-To: <115767@nixpkgs.nixlore.dev>
References: <115767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115767/commits/d123a3b7c261dcd024f29a4d0a75073815c219d3
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/jellyfin-mpv-shim/default.nix         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index f8edc479abe3..2db8fd32dfb2 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -20,11 +20,11 @@
 
 buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
-  version = "1.8.1";
+  version = "1.9.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-X7UL5uUegdtHc8PGucLc8OQpWnw0fxV88z4k5FgmIE0=";
+    sha256 = "sha256-6izvS8jCZERf5wEhOrgfRbRpr38kZAZ2t1OjiRk5pNY=";
   };
 
   propagatedBuildInputs = [
@@ -55,10 +55,10 @@ buildPythonApplication rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "Jellyfin MPV Shim Desktop";
-      exec = "jellyfin-mpv-desktop";
-      icon = "jellyfin-mpv-desktop";
-      desktopName = "jellyfin-mpv-desktop";
+      name = "Jellyfin Desktop";
+      exec = "jellyfin-desktop";
+      icon = "jellyfin-desktop";
+      desktopName = "jellyfin-desktop";
       comment = "MPV-based desktop and cast client for Jellyfin";
       genericName = "MPV-based desktop and cast client for Jellyfin";
       categories = "Video;AudioVideo;TV;Player";
@@ -84,10 +84,11 @@ buildPythonApplication rec {
 
   postInstall = ''
     mkdir -p $out/share/pixmaps
-    cp jellyfin_mpv_shim/integration/jellyfin-256.png $out/share/pixmaps/jellyfin-mpv-desktop.png
+    cp jellyfin_mpv_shim/integration/jellyfin-256.png $out/share/pixmaps/jellyfin-desktop.png
   '';
 
   postFixup = ''
+    wrapQtApp $out/bin/jellyfin-desktop
     wrapQtApp $out/bin/jellyfin-mpv-desktop
   '';
 
@@ -96,7 +97,7 @@ buildPythonApplication rec {
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
   meta = with lib; {
-    homepage = "https://github.com/iwalton3/jellyfin-mpv-shim";
+    homepage = "https://github.com/jellyfin/jellyfin-desktop";
     description = "Allows casting of videos to MPV via the jellyfin mobile and web app";
     license = licenses.gpl3;
     maintainers = with maintainers; [ jojosch ];
