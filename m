From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] pkg-configPackages: Fixes for darwin
Date: Mon, 23 Jan 2023 17:17:22 +0000
Message-ID: <212282.patch.75a70ff129f6@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/75a70ff129f6442ee8554470d71ce48fab00a527
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/pkg-config-packages.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/pkg-config-packages.nix b/pkgs/top-level/pkg-config-packages.nix
index 41613e20caf4..e30b6cc45509 100644
--- a/pkgs/top-level/pkg-config-packages.nix
+++ b/pkgs/top-level/pkg-config-packages.nix
@@ -68,7 +68,9 @@ pkgs: {
   "gtk+-3.0" = pkgs.gtk3;
   "gtk+-x11-2.0" = pkgs.gtk2-x11;
   "gtksourceview-3.0" = pkgs.gtksourceview3;
-  hidapi-libusb = pkgs.hidapi;
+  hidapi = if pkgs.stdenv.isDarwin then pkgs.hidapi else null;
+  hidapi-hidraw = if pkgs.stdenv.isDarwin then null else pkgs.hidapi;
+  hidapi-libusb = if pkgs.stdenv.isDarwin then null else pkgs.hidapi;
   icu-i18n = pkgs.icu;
   icu-uc = pkgs.icu;
   icu-io = pkgs.icu;
@@ -132,7 +134,7 @@ pkgs: {
   pthread = null; # in stdenv
   libpulse = pkgs.libpulseaudio;
   libpulse-simple = pkgs.libpulseaudio;
-  libpulse-mainloop-glib = pkgs.libpulseaudio;
+  libpulse-mainloop-glib = if pkgs.stdenv.isDarwin then null else pkgs.libpulseaudio;
   python = pkgs.python3;
 
   Qt5Concurrent = pkgs.qt5.qtbase;
@@ -174,10 +176,11 @@ pkgs: {
   tensorflow = pkgs.libtensorflow;
   uuid = pkgs.libossp_uuid;
   "vte-2.91" = pkgs.vte;
-  wayland-client = pkgs.wayland;
-  wayland-cursor = pkgs.wayland;
-  egl = pkgs.libGL;
-  wayland-server = pkgs.wayland;
+  wayland-client = if pkgs.stdenv.isDarwin then null else pkgs.wayland;
+  wayland-cursor = if pkgs.stdenv.isDarwin then null else pkgs.wayland;
+  egl = if pkgs.stdenv.isDarwin then null else pkgs.libGL;
+  wayland-scanner = pkgs.wayland;
+  wayland-server = if pkgs.stdenv.isDarwin then null else pkgs.wayland;
   "webkit2gtk-4.0" = pkgs.webkitgtk;
   "webkit2gtk-web-extension-4.0" = pkgs.webkitgtk;
   x11 = pkgs.xorg.libX11;
