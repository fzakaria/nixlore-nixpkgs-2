From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gst_all_1.gst-vaapi: fix build with Wayland, X11 or GL disabled
Date: Sat, 17 Sep 2022 16:58:54 +0000
Message-ID: <191685.patch.ca0fe5f58710@nixpkgs.nixlore.dev>
In-Reply-To: <191685@nixpkgs.nixlore.dev>
References: <191685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191685/commits/ca0fe5f5871028d42b36ea01eaa310eb98d08c8b
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-vaapi failed to build if X11 support was disabled in gst-plugins-base.
Also, it had several unnecessary X11 dependencies and was lacking Wayland
support due to missing wayland-protocols.

This package now builds successfully with all valid combinations of features
enabled in gst-plugins-base.
---
 .../libraries/gstreamer/base/default.nix      |  1 +
 .../libraries/gstreamer/vaapi/default.nix     | 22 +++++++++----------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 9877ac4c16c7..8ee1cb5285e0 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -148,6 +148,7 @@ stdenv.mkDerivation rec {
     # vs what was built) and to make them easier to search for.
     glEnabled = enableGl;
     waylandEnabled = enableWayland;
+    x11Enabled = enableX11;
   };
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 75c8fa25e2eb..2819af533fb9 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -7,11 +7,10 @@
 , bzip2
 , libva
 , wayland
+, wayland-protocols
 , libdrm
 , udev
 , xorg
-, libGLU
-, libGL
 , gstreamer
 , gst-plugins-bad
 , nasm
@@ -49,26 +48,25 @@ stdenv.mkDerivation rec {
     gst-plugins-base
     gst-plugins-bad
     libva
-    wayland
     libdrm
     udev
-    xorg.libX11
-    xorg.libXext
-    xorg.libXv
-    xorg.libXrandr
-    xorg.libSM
-    xorg.libICE
-    libGL
-    libGLU
     nasm
     libvpx
     python3
+  ] ++ lib.optionals gst-plugins-base.glEnabled [
+    xorg.libX11 # required by EGL even with X11 support disabled
+  ] ++ lib.optionals gst-plugins-base.waylandEnabled [
+    wayland
+    wayland-protocols
+  ] ++ lib.optionals gst-plugins-base.x11Enabled [
+    xorg.libXrandr
   ];
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
     "-Ddoc=disabled" # `hotdoc` not packaged in nixpkgs as of writing
-  ];
+  ]
+  ++ lib.optional (!gst-plugins-base.x11Enabled) "-Dwith_x11=no";
 
   postPatch = ''
     patchShebangs \
