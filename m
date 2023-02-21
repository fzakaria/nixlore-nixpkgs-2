From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1: make overwritable
Date: Tue, 21 Feb 2023 20:06:04 +0000
Message-ID: <217554.patch.94fd00cf02c5@nixpkgs.nixlore.dev>
In-Reply-To: <217554@nixpkgs.nixlore.dev>
References: <217554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217554/commits/94fd00cf02c532562c779789617ab467c7acd718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix               |  6 +++---
 pkgs/development/libraries/gstreamer/default.nix | 11 +++++++++--
 pkgs/top-level/all-packages.nix                  |  5 ++---
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index eb1e41a3d8dc..4a0d59f19c59 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -37,9 +37,9 @@ with lib;
       gobject-introspection = super.gobject-introspection.override { x11Support = false; };
       gpsd = super.gpsd.override { guiSupport = false; };
       graphviz = super.graphviz-nox;
-      gst_all_1 = super.gst_all_1 // {
-        gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableX11 = false; };
-      };
+      gst_all_1 = super.gst_all_1.overrideScope' (const (super': {
+        gst-plugins-base = super'.gst-plugins-base.override { enableX11 = false; };
+      }));
       imagemagick = super.imagemagick.override { libX11Support = false; libXtSupport = false; };
       imagemagickBig = super.imagemagickBig.override { libX11Support = false; libXtSupport = false; };
       libdevil = super.libdevil-nox;
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 9b67dd49c82b..659c25d58d4c 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,5 +1,12 @@
-{ callPackage, AudioToolbox, AVFoundation, Cocoa, CoreFoundation, CoreMedia, CoreServices, CoreVideo, DiskArbitration, Foundation, IOKit, MediaToolbox, OpenGL, VideoToolbox }:
+{ lib, pkgs }:
 
+(lib.makeScope pkgs.newScope (self:
+
+let
+  callPackage = self.callPackage;
+  # TODO: clean this up
+  inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
+in
 {
   gstreamer = callPackage ./core { inherit CoreServices; };
 
@@ -26,4 +33,4 @@
   gst-vaapi = callPackage ./vaapi { };
 
   # note: gst-python is in ./python/default.nix - called under pythonPackages
-}
+} // { libav = pkgs.ffmpeg; }))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33e3f7fd1601..ef727ef23b0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20130,9 +20130,8 @@ with pkgs;
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
 
-  gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
-    callPackage = newScope (gst_all_1 // { libav = pkgs.ffmpeg-headless; });
-    inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
+  gst_all_1 = recurseIntoAttrs (import ../development/libraries/gstreamer {
+    inherit lib pkgs;
   });
 
   gusb = callPackage ../development/libraries/gusb { };
