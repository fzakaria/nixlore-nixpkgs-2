From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lomiri-api
Date: Wed, 21 Dec 2022 09:26:00 +0000
Message-ID: <207080.patch.f04fabad8a58@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/f04fabad8a58e1df71a8dd6df44d100231121f61
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lomiri-api/default.nix |  45 --------
 pkgs/servers/mir/default.nix                  | 105 ++++++++++++++++++
 2 files changed, 105 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/misc/lomiri-api/default.nix
 create mode 100644 pkgs/servers/mir/default.nix

diff --git a/pkgs/applications/misc/lomiri-api/default.nix b/pkgs/applications/misc/lomiri-api/default.nix
deleted file mode 100644
index 438270d9baed..000000000000
--- a/pkgs/applications/misc/lomiri-api/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, pkgs
-, stdenv
-, fetchFromGitLab
-, cmake
-, extra-cmake-modules
-, glib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lomiri-api";
-  version = "unstable-2022-10-27";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.com";
-    owner = "ubports";
-    repo = "development/core/lomiri-api";
-    rev = "b906e5245fe1f4ac6e83e3ff04bd27d68e9d1603";
-    sha256 = "sha256-EVf1fhKB38F/0UyxTeiVWLR7NcX7JWLG7efJD6Zs1y8=";
-  };
-
-  postPatch = ''
-    # Fix broken path found in pc file
-    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" data/liblomiri-api.pc.in
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    glib
-  ];
-
-  cmakeFlags = [ "-DNO_TESTS=ON" ];
-
-  meta = with lib; {
-    description = "Lomiri API library";
-    homepage = "https://gitlab.com/ubports/development/core/lomiri-api";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ onny ];
-  };
-
-}
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
new file mode 100644
index 000000000000..63d5b4948e36
--- /dev/null
+++ b/pkgs/servers/mir/default.nix
@@ -0,0 +1,105 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, boost
+, egl-wayland
+, libglvnd
+, glm
+, glog
+, lttng-ust
+, udev
+, glib
+, wayland
+, libxcb
+, xorg
+, libdrm
+, mesa
+, libepoxy
+, nettle
+, libxkbcommon
+, libinput
+, libxmlxx
+, libuuid
+, pcre2
+, freetype
+, libyamlcpp
+, python39Packages
+, libevdev
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mir";
+  version = "unstable-2022-12-16";
+
+  src = fetchFromGitHub {
+    owner = "MirServer";
+    repo = "mir";
+    rev = "f9a5f64646170a2160fd1207bfac6701bee73347";
+    sha256 = "sha256-eeDdctT4tOL3jQwFjSu6SfOLn5AtuJ6r6sDXlbVU8ko=";
+  };
+
+  postPatch = ''
+    # Fix broken path found in pc file
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/core/mircore.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/core/mircore.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/renderers/gl/mir-renderer-gl-dev.pc.in
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/miral/miral.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/miral/miral.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/renderer/mirrenderer.pc.in
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" src/miroil/miroil.pc.in
+    sed -i "s|/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_INCLUDEDIR@|" src/miroil/miroil.pc.in
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    boost
+    egl-wayland
+    libglvnd
+    glm
+    glog
+    lttng-ust
+    udev
+    glib
+    wayland
+    libxcb
+    xorg.libXcursor
+    xorg.xorgproto
+    xorg.libX11
+    libdrm
+    mesa
+    libepoxy
+    nettle
+    libxkbcommon
+    libinput
+    libxmlxx
+    libuuid
+    pcre2
+    freetype
+    libyamlcpp
+    python39Packages.pillow
+    libevdev
+  ];
+
+  # Tests depend on further packages which are not yet packaged
+  cmakeFlags = [ "-DMIR_ENABLE_TESTS=OFF" ];
+
+  meta = with lib; {
+    description = "Compositor and display server used by Canonical";
+    homepage = "https://github.com/MirServer/mir";
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+      lgpl2Only
+      lgpl3Only
+    ];
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
