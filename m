From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: init at 1.12.2
Date: Tue, 01 Aug 2023 01:20:26 +0000
Message-ID: <246469.patch.ceab6a529ad8@nixpkgs.nixlore.dev>
In-Reply-To: <246469@nixpkgs.nixlore.dev>
References: <246469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246469/commits/ceab6a529ad87177687cf8c6bf2b2bba32c01f91
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fastfetch/default.nix      | 116 +++++++++++++++++++++
 pkgs/tools/misc/fastfetch/no-install.patch |  17 +++
 pkgs/top-level/all-packages.nix            |   6 ++
 3 files changed, 139 insertions(+)
 create mode 100644 pkgs/tools/misc/fastfetch/default.nix
 create mode 100644 pkgs/tools/misc/fastfetch/no-install.patch

diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
new file mode 100644
index 000000000000..c6136ed4b677
--- /dev/null
+++ b/pkgs/tools/misc/fastfetch/default.nix
@@ -0,0 +1,116 @@
+{ cmake
+, lib
+, pkg-config
+, stdenv
+, fetchFromGitHub
+, AppKit
+, Cocoa
+, CoreDisplay
+, CoreVideo
+, CoreWLAN
+, DisplayServices
+, Foundation
+, IOBluetooth
+, MediaRemote
+, OpenCL
+, chafa
+, darwin
+, dbus
+, dconf
+, egl-wayland
+, glibc
+, gsettings-desktop-schemas
+, imagemagick
+, libglvnd
+, libnma
+, libpulseaudio
+, mesa
+, ocl-icd
+, opencl-headers
+, pciutils
+, rpm
+, sqlite
+, util-linux
+, vulkan-headers
+, vulkan-loader
+, wayland
+, xorg
+, xfce
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastfetch";
+  version = "1.12.2";
+
+  src = fetchFromGitHub {
+    owner = "fastfetch-cli";
+    repo = "fastfetch";
+    rev = "${finalAttrs.version}";
+    sha256 = "l9fIm7+dBsOqGoFUYtpYESAjDy3496rDTUDQjbNU4U0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    imagemagick
+    chafa
+    sqlite
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    dbus
+    dconf
+    egl-wayland
+    glibc
+    gsettings-desktop-schemas
+    libglvnd
+    libnma
+    libpulseaudio
+    mesa
+    ocl-icd
+    opencl-headers
+    pciutils
+    rpm
+    util-linux
+    vulkan-headers
+    vulkan-loader
+    wayland
+    xfce.xfconf
+    zlib
+    (with xorg; [ libxcb libXrandr ])
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    Cocoa
+    CoreDisplay
+    CoreVideo
+    CoreWLAN
+    DisplayServices
+    Foundation
+    IOBluetooth
+    MediaRemote
+    OpenCL
+    darwin.moltenvk
+  ];
+
+  #
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-macro-redefined"
+    "-Wno-implicit-int-float-conversion"
+  ];
+
+  patches = [ ./no-install.patch ];
+
+  cmakeFlags = [ "--no-warn-unused-cli" ];
+
+  meta = {
+    description = "Fastfetch is a neofetch-like tool for fetching system information and displaying them in a pretty way. It is written mainly in C, with performance and customizability in mind";
+    homepage = "https://github.com/fastfetch-cli/fastfetch";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/tools/misc/fastfetch/no-install.patch b/pkgs/tools/misc/fastfetch/no-install.patch
new file mode 100644
index 000000000000..095e8332505d
--- /dev/null
+++ b/pkgs/tools/misc/fastfetch/no-install.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3b777ba..e618db8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -759,12 +759,6 @@ install(
+     DESTINATION "${CMAKE_INSTALL_BINDIR}"
+ )
+ 
+-install(
+-    FILES "${CMAKE_SOURCE_DIR}/src/data/config_system.txt"
+-    DESTINATION "${CMAKE_INSTALL_SYSCONFDIR}/${CMAKE_PROJECT_NAME}"
+-    RENAME "config.conf"
+-)
+-
+ install(
+     FILES "${CMAKE_SOURCE_DIR}/completions/bash"
+     DESTINATION "${CMAKE_INSTALL_DATAROOTDIR}/bash-completion/completions"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e99c0c8b6884..a3fba7bd91f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41578,4 +41578,10 @@ with pkgs;
   gitrs = callPackage ../tools/misc/gitrs { };
 
   wttrbar = callPackage ../applications/misc/wttrbar { };
+
+  fastfetch = darwin.apple_sdk_11_0.callPackage ../tools/misc/fastfetch {
+    inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa CoreDisplay CoreVideo CoreWLAN DisplayServices
+                                               Foundation IOBluetooth MediaRemote OpenCL;
+  };
+
 }
