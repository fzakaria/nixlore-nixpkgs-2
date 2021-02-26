From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1: Convert into a scope
Date: Fri, 26 Feb 2021 20:26:57 +0000
Message-ID: <114503.patch.b4db8742bce6@nixpkgs.nixlore.dev>
In-Reply-To: <114503@nixpkgs.nixlore.dev>
References: <114503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114503/commits/b4db8742bce6ca17e3d8b0e657e7abae58b169ed
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way things are easily overrideable in a coherent manner.
---
 .../libraries/gstreamer/default.nix           | 33 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  5 +--
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 1fdd67d836e7..3c7d0c5445b7 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,29 +1,32 @@
-{ callPackage, CoreServices }:
+{ pkgs, lib }:
 
-rec {
-  gstreamer = callPackage ./core { inherit CoreServices; };
+lib.makeScope pkgs.newScope (self: let
+  inherit (self) callPackage;
+in {
+
+  gstreamer = callPackage ./core {
+    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   gstreamermm = callPackage ./gstreamermm { };
 
-  gst-plugins-base = callPackage ./base { inherit gstreamer; };
+  gst-plugins-base = callPackage ./base { };
 
-  gst-plugins-good = callPackage ./good { inherit gst-plugins-base; };
+  gst-plugins-good = callPackage ./good { };
 
-  gst-plugins-bad = callPackage ./bad { inherit gst-plugins-base; };
+  gst-plugins-bad = callPackage ./bad { };
 
-  gst-plugins-ugly = callPackage ./ugly { inherit gst-plugins-base; };
+  gst-plugins-ugly = callPackage ./ugly { };
 
-  gst-rtsp-server = callPackage ./rtsp-server { inherit gst-plugins-base gst-plugins-bad; };
+  gst-rtsp-server = callPackage ./rtsp-server { };
 
-  gst-libav = callPackage ./libav { inherit gst-plugins-base; };
+  gst-libav = callPackage ./libav { libav = pkgs.ffmpeg; };
 
-  gst-devtools = callPackage ./devtools { inherit gstreamer gst-plugins-base; };
+  gst-devtools = callPackage ./devtools { };
 
-  gst-editing-services = callPackage ./ges { inherit gst-plugins-base gst-plugins-bad gst-devtools; };
+  gst-editing-services = callPackage ./ges { };
 
-  gst-vaapi = callPackage ./vaapi {
-    inherit gst-plugins-base gstreamer gst-plugins-bad;
-  };
+  gst-vaapi = callPackage ./vaapi { };
 
   # note: gst-python is in ./python/default.nix - called under pythonPackages
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8433db5235f..a2aedf4a07bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14107,10 +14107,7 @@ in
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
 
-  gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
-    callPackage = newScope { libav = pkgs.ffmpeg; };
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  });
+  gst_all_1 = recurseIntoAttrs(import ../development/libraries/gstreamer { inherit pkgs lib; });
 
   gusb = callPackage ../development/libraries/gusb { };
 
