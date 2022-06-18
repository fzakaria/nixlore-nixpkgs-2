From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire: 0.7.2 -> 0.7.3
Date: Sat, 18 Jun 2022 04:03:54 +0000
Message-ID: <178093.patch.ac5778119d0d@nixpkgs.nixlore.dev>
In-Reply-To: <178093@nixpkgs.nixlore.dev>
References: <178093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178093/commits/ac5778119d0dc19e8aa12a0e6c18d9206a84a182
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/window-managers/wayfire/default.nix | 12 ++++++++----
 .../window-managers/wayfire/wf-shell.nix             |  3 ++-
 pkgs/top-level/all-packages.nix                      |  3 +--
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index 120ff6cf6973..f5c5441d16e5 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -1,21 +1,21 @@
 { lib, stdenv, fetchurl, cmake, meson, ninja, pkg-config
 , cairo, doctest, libdrm, libexecinfo, libinput, libjpeg, libxkbcommon, wayland
-, wayland-protocols, wf-config, wlroots, mesa
+, wayland-protocols, wf-config, wlroots, mesa, pango
 }:
 
 stdenv.mkDerivation rec {
   pname = "wayfire";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchurl {
     url = "https://github.com/WayfireWM/wayfire/releases/download/v${version}/wayfire-${version}.tar.xz";
-    sha256 = "1gasijjyfl00zpy6j9hh6qpwv0sw42h9irycbnm693j3vw9mcy66";
+    sha256 = "sha256-mdHVGx24jDDeZIQJT9At85qCy7UDNh5Sq8HZT4NXy18=";
   };
 
   nativeBuildInputs = [ cmake meson ninja pkg-config wayland ];
   buildInputs = [
     cairo doctest libdrm libexecinfo libinput libjpeg libxkbcommon wayland
-    wayland-protocols wf-config wlroots mesa
+    wayland-protocols wf-config wlroots mesa pango
   ];
 
   # CMake is just used for finding doctest.
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [ "--sysconfdir" "/etc" ];
 
+  passthru = {
+    providedSessions = [ "wayfire" ];
+  };
+
   meta = with lib; {
     homepage = "https://wayfire.org/";
     description = "3D Wayland compositor";
diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
index bd9bcb30d107..27a239727230 100644
--- a/pkgs/applications/window-managers/wayfire/wf-shell.nix
+++ b/pkgs/applications/window-managers/wayfire/wf-shell.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchurl, meson, ninja, pkg-config, wayland, git
 , alsa-lib, gtkmm3, gtk-layer-shell, pulseaudio, wayfire, wf-config
+, wlroots
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ meson ninja pkg-config wayland ];
   buildInputs = [
-    alsa-lib gtkmm3 gtk-layer-shell pulseaudio wayfire wf-config
+    alsa-lib gtkmm3 gtk-layer-shell pulseaudio wayfire wf-config wlroots
   ];
 
   mesonFlags = [ "--sysconfdir" "/etc" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76d16b9519df..49f75da0c1d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30641,8 +30641,7 @@ with pkgs;
   wayfireApplications = wayfireApplications-unwrapped.withPlugins (plugins: [ plugins.wf-shell ]);
   inherit (wayfireApplications) wayfire wcm;
   wayfireApplications-unwrapped = recurseIntoAttrs (
-    (callPackage ../applications/window-managers/wayfire/applications.nix { }).
-    extend (_: _: { wlroots = wlroots_0_14; })
+    callPackage ../applications/window-managers/wayfire/applications.nix { }
   );
   wayfirePlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/wayfire/plugins.nix {
