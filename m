From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nyxt: remove unused dependency (notify-osd)
Date: Mon, 31 May 2021 18:12:00 +0000
Message-ID: <125113.patch.c4d8032c916f@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113/commits/c4d8032c916f1378f4fbe57e850c85eb582f58b3
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/nyxt/default.nix      | 39 +++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 59bb2adbf518..bf3b0d5541f7 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -1,9 +1,19 @@
-{ stdenv, lib, lispPackages
-, makeWrapper, wrapGAppsHook, gst_all_1
-, glib, gdk-pixbuf, cairo
-, mime-types, pango, gtk3
-, glib-networking, gsettings-desktop-schemas
-, xclip, notify-osd, enchant
+{ stdenv
+, lib
+, lispPackages
+, makeWrapper
+, wrapGAppsHook
+, gst_all_1
+, glib
+, gdk-pixbuf
+, cairo
+, mime-types
+, pango
+, gtk3
+, glib-networking
+, gsettings-desktop-schemas
+, xclip
+, enchant
 }:
 
 stdenv.mkDerivation rec {
@@ -14,17 +24,24 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
   gstBuildInputs = with gst_all_1; [
-    gstreamer gst-libav
+    gstreamer
+    gst-libav
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
   ];
   buildInputs = [
-    glib gdk-pixbuf cairo
-    mime-types pango gtk3
-    glib-networking gsettings-desktop-schemas
-    xclip notify-osd enchant
+    glib
+    gdk-pixbuf
+    cairo
+    mime-types
+    pango
+    gtk3
+    glib-networking
+    gsettings-desktop-schemas
+    xclip
+    enchant
   ] ++ gstBuildInputs;
 
   GST_PLUGIN_SYSTEM_PATH_1_0 = lib.concatMapStringsSep ":" (p: "${p}/lib/gstreamer-1.0") gstBuildInputs;
