From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] mir
Date: Wed, 21 Dec 2022 09:26:01 +0000
Message-ID: <207080.patch.36599b0453b3@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/36599b0453b305872fbd4e3edd713580feaede34
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mir/default.nix | 105 -------------------------
 pkgs/servers/mir/default.nix           |   4 +
 pkgs/top-level/all-packages.nix        |   2 +
 3 files changed, 6 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/misc/mir/default.nix

diff --git a/pkgs/applications/misc/mir/default.nix b/pkgs/applications/misc/mir/default.nix
deleted file mode 100644
index 63d5b4948e36..000000000000
--- a/pkgs/applications/misc/mir/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{ lib
-, pkgs
-, stdenv
-, fetchFromGitHub
-, cmake
-, extra-cmake-modules
-, boost
-, egl-wayland
-, libglvnd
-, glm
-, glog
-, lttng-ust
-, udev
-, glib
-, wayland
-, libxcb
-, xorg
-, libdrm
-, mesa
-, libepoxy
-, nettle
-, libxkbcommon
-, libinput
-, libxmlxx
-, libuuid
-, pcre2
-, freetype
-, libyamlcpp
-, python39Packages
-, libevdev
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mir";
-  version = "unstable-2022-12-16";
-
-  src = fetchFromGitHub {
-    owner = "MirServer";
-    repo = "mir";
-    rev = "f9a5f64646170a2160fd1207bfac6701bee73347";
-    sha256 = "sha256-eeDdctT4tOL3jQwFjSu6SfOLn5AtuJ6r6sDXlbVU8ko=";
-  };
-
-  postPatch = ''
-    # Fix broken path found in pc file
-    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/core/mircore.pc.in
-    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/core/mircore.pc.in
-    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/renderers/gl/mir-renderer-gl-dev.pc.in
-    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/miral/miral.pc.in
-    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/miral/miral.pc.in
-    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/renderer/mirrenderer.pc.in
-    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/miroil/miroil.pc.in
-    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/miroil/miroil.pc.in
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    boost
-    egl-wayland
-    libglvnd
-    glm
-    glog
-    lttng-ust
-    udev
-    glib
-    wayland
-    libxcb
-    xorg.libXcursor
-    xorg.xorgproto
-    xorg.libX11
-    libdrm
-    mesa
-    libepoxy
-    nettle
-    libxkbcommon
-    libinput
-    libxmlxx
-    libuuid
-    pcre2
-    freetype
-    libyamlcpp
-    python39Packages.pillow
-    libevdev
-  ];
-
-  # Tests depend on further packages which are not yet packaged
-  cmakeFlags = [ "-DMIR_ENABLE_TESTS=OFF" ];
-
-  meta = with lib; {
-    description = "Compositor and display server used by Canonical";
-    homepage = "https://github.com/MirServer/mir";
-    license = with licenses; [
-      gpl2Only
-      gpl3Only
-      lgpl2Only
-      lgpl3Only
-    ];
-    maintainers = with maintainers; [ onny ];
-  };
-
-}
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 63d5b4948e36..4885cdf73647 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation rec {
     sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/renderer/mirrenderer.pc.in
     sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/miroil/miroil.pc.in
     sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/miroil/miroil.pc.in
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/wayland/mirwayland.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/wayland/mirwayland.pc.in
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/platform/mirplatform.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/platform/mirplatform.pc.in
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5f2e38fb606..cc707d887462 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24481,6 +24481,8 @@ with pkgs;
 
   miniflux = callPackage ../servers/miniflux { };
 
+  mir = callPackage ../servers/mir { };
+
   icinga2 = callPackage ../servers/monitoring/icinga2 { };
 
   icinga2-agent = callPackage ../servers/monitoring/icinga2 {
