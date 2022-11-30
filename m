From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire: 0.7.2 -> 0.7.4
Date: Wed, 30 Nov 2022 13:48:21 +0000
Message-ID: <203754.patch.80b592a1e37b@nixpkgs.nixlore.dev>
In-Reply-To: <203754@nixpkgs.nixlore.dev>
References: <203754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203754/commits/80b592a1e37b4e8eba66750f1eb61816147b3be1
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WayfireWM/wayfire/releases/tag/v0.7.4
---
 pkgs/applications/window-managers/wayfire/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix                       |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index 120ff6cf6973..db6e7351fe80 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -1,22 +1,24 @@
 { lib, stdenv, fetchurl, cmake, meson, ninja, pkg-config
 , cairo, doctest, libdrm, libexecinfo, libinput, libjpeg, libxkbcommon, wayland
-, wayland-protocols, wf-config, wlroots, mesa
+, wayland-protocols, wf-config, wlroots, mesa, pango
 }:
 
 stdenv.mkDerivation rec {
   pname = "wayfire";
-  version = "0.7.2";
+  version = "0.7.4";
 
   src = fetchurl {
     url = "https://github.com/WayfireWM/wayfire/releases/download/v${version}/wayfire-${version}.tar.xz";
-    sha256 = "1gasijjyfl00zpy6j9hh6qpwv0sw42h9irycbnm693j3vw9mcy66";
+    sha256 = "sha256-ieN19zINe9QCPZ+Umfl57nIJWUr7taoM/Yl5NKfwUU0=";
   };
 
+
   nativeBuildInputs = [ cmake meson ninja pkg-config wayland ];
   buildInputs = [
     cairo doctest libdrm libexecinfo libinput libjpeg libxkbcommon wayland
-    wayland-protocols wf-config wlroots mesa
+    wayland-protocols wf-config mesa pango
   ];
+  propagatedBuildInputs = [ wlroots ];
 
   # CMake is just used for finding doctest.
   dontUseCmakeConfigure = true;
@@ -29,5 +31,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ qyliss wucke13 ];
     platforms = platforms.unix;
+    changelog = "https://github.com/WayfireWM/wayfire/releases/tag/${version}";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7b2772e1893..88040cb2fff4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33170,7 +33170,7 @@ with pkgs;
   inherit (wayfireApplications) wayfire wcm;
   wayfireApplications-unwrapped = recurseIntoAttrs (
     (callPackage ../applications/window-managers/wayfire/applications.nix { }).
-    extend (_: _: { wlroots = wlroots_0_14; })
+    extend (_: _: { wlroots = wlroots_0_15; })
   );
   wayfirePlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/wayfire/plugins.nix {
