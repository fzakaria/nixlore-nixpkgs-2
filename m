From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.6.1beta -> 0.8.1beta
Date: Thu, 30 Jun 2022 00:50:18 +0000
Message-ID: <179650.patch.b9c6304bcc5a@nixpkgs.nixlore.dev>
In-Reply-To: <179650@nixpkgs.nixlore.dev>
References: <179650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179650/commits/b9c6304bcc5a9c276490370f35ae014329e18774
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprland/default.nix      | 22 ++++++++++++++-----
 .../hyprland/system-wlroots.patch             | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++---
 3 files changed, 43 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/window-managers/hyprland/system-wlroots.patch

diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
index 50b52a01d604..884964cf980c 100644
--- a/pkgs/applications/window-managers/hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprland/default.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "hyprland";
-  version = "0.6.1beta";
+  version = "0.8.1beta";
 
   # When updating Hyprland, the overridden wlroots commit must be bumped to match the commit upstream uses.
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-0Msqe2ErAJvnO1zHoB2k6TkDhTYnHRGkvJrfSG12dTU=";
+    sha256 = "sha256-qyRH3omJmqCnuCSe6//7voGdYBZOLO/BWJt0sXyPztg=";
   };
 
   nativeBuildInputs = [
@@ -47,9 +47,16 @@ stdenv.mkDerivation rec {
     xcbutilwm
   ];
 
-  # build with system wlroots
+  patches = [
+    ./system-wlroots.patch
+  ];
+
   postPatch = ''
+    # build with system wlroots
     sed -Ei 's/"\.\.\/wlroots\/include\/([a-zA-Z0-9./_-]+)"/<\1>/g' src/includes.hpp
+
+    # fix hardcoded /usr paths
+    substituteInPlace src/render/OpenGL.cpp --replace "/usr" "$out"
   '';
 
   preConfigure = ''
@@ -58,7 +65,7 @@ stdenv.mkDerivation rec {
 
   postBuild = ''
     pushd ../hyprctl
-    $CXX -std=c++20 -w ./main.cpp -o ./hyprctl
+    $CXX -std=c++23 -w ./main.cpp -o ./hyprctl
     popd
   '';
 
@@ -66,10 +73,15 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     install -m755 ./Hyprland $out/bin
     install -m755 ../hyprctl/hyprctl $out/bin
+
+    mkdir -p $out/share/hyprland
+    install ../assets/wall_2K.png $out/share/hyprland
+    install ../assets/wall_4K.png $out/share/hyprland
+    install ../assets/wall_8K.png $out/share/hyprland
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/vaxerski/Hyprland";
+    homepage = "https://github.com/hyprwm/Hyprland";
     description = "A dynamic tiling Wayland compositor that doesn't sacrifice on its looks";
     license = licenses.bsd3;
     platforms = platforms.linux;
diff --git a/pkgs/applications/window-managers/hyprland/system-wlroots.patch b/pkgs/applications/window-managers/hyprland/system-wlroots.patch
new file mode 100644
index 000000000000..8a47f3f2a561
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprland/system-wlroots.patch
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c93a9f3..3c39e1e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -42,7 +42,7 @@ add_compile_options(-Wall -Wextra -Wno-unused-parameter -Wno-unused-value -Wno-m
+ find_package(Threads REQUIRED)
+ 
+ find_package(PkgConfig REQUIRED)
+-pkg_check_modules(deps REQUIRED IMPORTED_TARGET wayland-server wayland-client wayland-cursor wayland-protocols cairo pango pangocairo libdrm egl xkbcommon libinput xcb) # we do not check for wlroots, as we provide it ourselves
++pkg_check_modules(deps REQUIRED IMPORTED_TARGET wayland-server wayland-client wayland-cursor wayland-protocols cairo pango pangocairo libdrm egl xkbcommon wlroots libinput xcb)
+ 
+ file(GLOB_RECURSE SRCFILES "src/*.cpp")
+ 
+@@ -80,7 +80,7 @@ include(CPack)
+ target_link_libraries(Hyprland PkgConfig::deps)
+ 
+ target_link_libraries(Hyprland
+-        ${CMAKE_SOURCE_DIR}/subprojects/wlroots/build/libwlroots.so.11032 # wlroots is provided by us
++        wlroots
+         pixman-1
+         OpenGL
+         GLESv2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25bac6e56b2c..0422e5569a95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3904,14 +3904,15 @@ with pkgs;
   humioctl = callPackage ../applications/logging/humioctl {};
 
   hyprland = callPackage ../applications/window-managers/hyprland {
+    stdenv = gcc12Stdenv;
     wlroots = wlroots.overrideAttrs (_: {
-      version = "unstable-2022-06-07";
+      version = "unstable-2022-07-12";
       src = fetchFromGitLab {
         domain = "gitlab.freedesktop.org";
         owner = "wlroots";
         repo = "wlroots";
-        rev = "b89ed9015c3fbe8d339e9d65cf70fdca6e5645bc";
-        sha256 = "sha256-8y3u8CoigjoZOVbA2wCWBHlDNEakv0AVxU46/cOC00s=";
+        rev = "5dc1d4671dd2ca3c1f0f09587c463fdbb542f0a4";
+        sha256 = "sha256-xtQ0zwJZwN8sciruveM10CzKz6TWxBY8SyXa8E4jly4=";
       };
     });
   };
