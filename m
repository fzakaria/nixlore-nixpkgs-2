From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice-gtk: Fix audio
Date: Fri, 22 Sep 2023 21:11:15 +0000
Message-ID: <256767.patch.f3a2e8f46f74@nixpkgs.nixlore.dev>
In-Reply-To: <256767@nixpkgs.nixlore.dev>
References: <256767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256767/commits/f3a2e8f46f744dbc201f1d965b456c99080a132a
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix audio when using spicy to connect to qemu by making gstreamer
available.

Playing sounds in a vm previously failed with
```
GSpice-WARNING **: 22:52:19.725: Failed to create pipeline: no element "appsrc"
```
---
 pkgs/development/libraries/spice-gtk/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
index 16a68ed67ea0..429a47433896 100644
--- a/pkgs/development/libraries/spice-gtk/default.nix
+++ b/pkgs/development/libraries/spice-gtk/default.nix
@@ -20,6 +20,7 @@
 , libsoup_3
 , libusb1
 , lz4
+, makeWrapper
 , meson
 , mesonEmulatorHook
 , ninja
@@ -80,6 +81,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     gtk-doc
+    makeWrapper
     meson
     ninja
     perl
@@ -94,14 +96,11 @@ stdenv.mkDerivation rec {
     wayland-scanner
   ];
 
-  propagatedBuildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ];
-
   buildInputs = [
     cyrus_sasl
     libepoxy
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
     gtk3
     json-glib
     libcacard
@@ -152,6 +151,10 @@ stdenv.mkDerivation rec {
     patchShebangs subprojects/keycodemapdb/tools/keymap-gen
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/spicy --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  '';
+
   meta = with lib; {
     description = "GTK 3 SPICE widget";
     longDescription = ''
