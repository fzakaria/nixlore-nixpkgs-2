From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzztrax: reformat
Date: Mon, 22 May 2023 07:13:03 +0000
Message-ID: <233364.patch.1aded019cb53@nixpkgs.nixlore.dev>
In-Reply-To: <233364@nixpkgs.nixlore.dev>
References: <233364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233364/commits/1aded019cb53e5ab22f3bf4f75268daabc8f7193
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/buzztrax/default.nix | 55 +++++++++++++-------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/audio/buzztrax/default.nix b/pkgs/applications/audio/buzztrax/default.nix
index 16d902b9402b..85d8fbed7671 100644
--- a/pkgs/applications/audio/buzztrax/default.nix
+++ b/pkgs/applications/audio/buzztrax/default.nix
@@ -1,13 +1,25 @@
-{ stdenv, lib, fetchFromGitHub, wrapGAppsHook, makeFontsConf
-, autoreconfHook, gtk-doc, intltool, libtool, pkg-config, yelp-tools, itstool
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, gtk-doc
+, intltool
+, itstool
+, libtool
+, pkg-config
+, wrapGAppsHook
+, yelp-tools
+, clutter-gtk
 , gst_all_1
-, glib, libgsf, libxml2
-, clutter-gtk, gtk2
-, orc, fluidsynth
+, glib
+, gtk2
+, libgsf
+, libxml2
+, fluidsynth
+, orc
 }:
 
 stdenv.mkDerivation {
-
   pname = "buzztrax";
   version = "unstable-2022-01-26";
 
@@ -22,30 +34,36 @@ stdenv.mkDerivation {
     touch AUTHORS
   '';
 
-  # 'g_memdup' is deprecated: Use 'g_memdup2' instead
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-
   nativeBuildInputs = [
-    autoreconfHook gtk-doc intltool libtool pkg-config
-    wrapGAppsHook yelp-tools itstool
+    autoreconfHook
+    gtk-doc
+    intltool
+    itstool
+    libtool
+    pkg-config
+    wrapGAppsHook
+    yelp-tools
   ];
 
   buildInputs = [
-
+    clutter-gtk
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-    glib libgsf libxml2
-    clutter-gtk gtk2
-
-    ## Optional
+    glib
+    gtk2
+    libgsf
+    libxml2
+    # optional packages
+    fluidsynth
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
     orc
-    fluidsynth
   ];
 
+  # 'g_memdup' is deprecated: Use 'g_memdup2' instead
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   meta = with lib; {
     description = "Buzztrax is a modular music composer for Linux.";
     homepage = "https://www.buzztrax.org/";
@@ -53,5 +71,4 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.bendlas ];
     platforms = platforms.unix;
   };
-
 }
