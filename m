From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa-demos: 8.4.0 -> 8.5.0
Date: Mon, 11 Jul 2022 11:51:33 +0000
Message-ID: <181090.patch.eda07a0e8f11@nixpkgs.nixlore.dev>
In-Reply-To: <181090@nixpkgs.nixlore.dev>
References: <181090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181090/commits/eda07a0e8f116803c4120aa26e248c86b531b91c
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mesa-demos/default.nix    | 24 ++++++++++++-------
 .../graphics/mesa-demos/demos-data-dir.patch  | 13 ++++++++++
 2 files changed, 29 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/graphics/mesa-demos/demos-data-dir.patch

diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
index 550b06d0f0e2..11ca657ebfed 100644
--- a/pkgs/tools/graphics/mesa-demos/default.nix
+++ b/pkgs/tools/graphics/mesa-demos/default.nix
@@ -1,19 +1,27 @@
-{ lib, stdenv, fetchurl, freeglut, glew, libGL, libGLU, libX11, libXext, mesa, pkg-config, wayland }:
+{ lib, stdenv, fetchurl, freeglut, glew, libGL, libGLU, libX11, libXext, mesa
+, meson, ninja, pkg-config, wayland, wayland-protocols }:
 
 stdenv.mkDerivation rec {
   pname = "mesa-demos";
-  version = "8.4.0";
+  version = "8.5.0";
 
   src = fetchurl {
-    url = "ftp://ftp.freedesktop.org/pub/mesa/demos/${pname}-${version}.tar.bz2";
-    sha256 = "0zgzbz55a14hz83gbmm0n9gpjnf5zadzi2kjjvkn6khql2a9rs81";
+    url = "https://archive.mesa3d.org/demos/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-zqLfCoDwmjD2NcTrGmcr+Qxd3uC4539NcAQWaO9xqsE=";
   };
 
-  buildInputs = [ freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland ];
-  nativeBuildInputs = [ pkg-config ];
+  patches = [
+    # https://gitlab.freedesktop.org/mesa/demos/-/merge_requests/83
+    ./demos-data-dir.patch
+  ];
 
-  configureFlags = [ "--with-system-data-files" ];
-  enableParallelBuilding = true;
+  buildInputs = [
+    freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland
+    wayland-protocols
+  ];
+  nativeBuildInputs = [ meson ninja pkg-config ];
+
+  mesonFlags = [ "-Dwith-system-data-files=true" ];
 
   meta = with lib; {
     description = "Collection of demos and test programs for OpenGL and Mesa";
diff --git a/pkgs/tools/graphics/mesa-demos/demos-data-dir.patch b/pkgs/tools/graphics/mesa-demos/demos-data-dir.patch
new file mode 100644
index 000000000000..d2f22a675ce3
--- /dev/null
+++ b/pkgs/tools/graphics/mesa-demos/demos-data-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/meson.build b/meson.build
+index 282c39629da54ba6d7e1e380ffcf70da15e48d83..0c15274bff62b43f95ca7d7c5e29cc2dbd3cc42f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -29,7 +29,7 @@ null_dep = dependency('', required : false)
+ 
+ demos_data_dir = '../data/'
+ if get_option('with-system-data-files')
+-  demos_data_dir = get_option('datadir') / 'mesa-demos'
++  demos_data_dir = get_option('prefix') / get_option('datadir') / 'mesa-demos/'
+ endif
+ add_project_arguments(
+   '-DDEMOS_DATA_DIR="@0@"'.format(demos_data_dir),
