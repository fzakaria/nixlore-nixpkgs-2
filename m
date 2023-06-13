From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sway: remove unused build inputs
Date: Tue, 13 Jun 2023 20:24:46 +0000
Message-ID: <237625.patch.c31a8a8770d8@nixpkgs.nixlore.dev>
In-Reply-To: <237625@nixpkgs.nixlore.dev>
References: <237625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237625/commits/c31a8a8770d8d784f0e67815f10b87e9f138f0d5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these have been used since before Sway 1.0.
---
 pkgs/applications/window-managers/sway/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 01506b391dfa..8fac35bd7190 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -1,23 +1,22 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, substituteAll, swaybg
 , meson, ninja, pkg-config, wayland-scanner, scdoc
 , wayland, libxkbcommon, pcre2, json_c, libevdev
-, pango, cairo, libinput, libcap, pam, gdk-pixbuf, librsvg
+
+, pango, cairo, libinput, gdk-pixbuf, librsvg
 , wlroots_0_16, wayland-protocols, libdrm
 , nixosTests
 # Used by the NixOS module:
 , isNixOS ? false
 , enableXWayland ? true, xorg
 , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
-, dbusSupport ? true
-, dbus
-, trayEnabled ? systemdSupport && dbusSupport
+, trayEnabled ? systemdSupport
 }:
 
 # The "sd-bus-provider" meson option does not include a "none" option,
 # but it is silently ignored iff "-Dtray=disabled".  We use "basu"
 # (which is not in nixpkgs) instead of "none" to alert us if this
 # changes: https://github.com/swaywm/sway/issues/6843#issuecomment-1047288761
-assert trayEnabled -> systemdSupport && dbusSupport;
+assert trayEnabled -> systemdSupport;
 let sd-bus-provider = if systemdSupport then "libsystemd" else "basu"; in
 
 stdenv.mkDerivation rec {
@@ -65,11 +64,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     wayland libxkbcommon pcre2 json_c libevdev
-    pango cairo libinput libcap pam gdk-pixbuf librsvg
+    pango cairo libinput gdk-pixbuf librsvg
     wayland-protocols libdrm
     (wlroots_0_16.override { inherit enableXWayland; })
-  ] ++ lib.optionals dbusSupport [
-    dbus
   ] ++ lib.optionals enableXWayland [
     xorg.xcbutilwm
   ];
