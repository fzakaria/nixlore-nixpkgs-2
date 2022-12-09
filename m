From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mesa-demos: fix build on Darwin
Date: Fri, 09 Dec 2022 16:35:59 +0000
Message-ID: <205327.patch.e79dbb918a26@nixpkgs.nixlore.dev>
In-Reply-To: <205327@nixpkgs.nixlore.dev>
References: <205327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205327/commits/e79dbb918a261599e2e0bfc32548494681de1561
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mesa-demos/default.nix | 23 ++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
index 11ca657ebfed..efc58c370736 100644
--- a/pkgs/tools/graphics/mesa-demos/default.nix
+++ b/pkgs/tools/graphics/mesa-demos/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, freeglut, glew, libGL, libGLU, libX11, libXext, mesa
+{ lib, stdenv, fetchurl, fetchpatch
+, freeglut, glew, libGL, libGLU, libX11, libXext, mesa
 , meson, ninja, pkg-config, wayland, wayland-protocols }:
 
 stdenv.mkDerivation rec {
@@ -13,21 +14,31 @@ stdenv.mkDerivation rec {
   patches = [
     # https://gitlab.freedesktop.org/mesa/demos/-/merge_requests/83
     ./demos-data-dir.patch
+
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/demos/-/commit/b6d183f9943a275990aef7f08773e54c597572e5.patch";
+      sha256 = "4UdV+cxvNRqoT+Pdy0gkCPXJbhFr6CSCw/UOOB+rvuw=";
+    })
   ];
 
   buildInputs = [
-    freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland
+    freeglut glew libX11 libXext libGL libGLU mesa wayland
     wayland-protocols
-  ];
+  ] ++ lib.optional (mesa ? osmesa) mesa.osmesa ;
   nativeBuildInputs = [ meson ninja pkg-config ];
 
-  mesonFlags = [ "-Dwith-system-data-files=true" ];
+  mesonFlags = [
+    "-Degl=${if stdenv.isDarwin then "disabled" else "auto"}"
+    "-Dlibdrm=${if mesa.libdrm == null then "disabled" else "enabled"}"
+    "-Dosmesa=${if mesa ? osmesa then "enabled" else "disabled"}"
+    "-Dwayland=${if wayland.withLibraries then "enabled" else "disabled"}"
+    "-Dwith-system-data-files=true"
+  ];
 
   meta = with lib; {
+    inherit (mesa.meta) homepage platforms;
     description = "Collection of demos and test programs for OpenGL and Mesa";
-    homepage = "https://www.mesa3d.org/";
     license = licenses.mit;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ andersk ];
   };
 }
