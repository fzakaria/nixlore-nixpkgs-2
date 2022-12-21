From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mir: init at unstable-2022-12-16
Date: Wed, 21 Dec 2022 09:25:59 +0000
Message-ID: <207080.patch.f7579a502cb1@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/f7579a502cb138aa46e82e845f490be1c9414402
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mir/default.nix | 105 +++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/applications/misc/mir/default.nix

diff --git a/pkgs/applications/misc/mir/default.nix b/pkgs/applications/misc/mir/default.nix
new file mode 100644
index 000000000000..63d5b4948e36
--- /dev/null
+++ b/pkgs/applications/misc/mir/default.nix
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
