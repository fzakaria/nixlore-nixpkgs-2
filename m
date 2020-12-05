From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] resolve merge conflicts
Date: Sat, 05 Dec 2020 13:04:25 +0000
Message-ID: <105970.patch.bda94152b81e@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970/commits/bda94152b81e9ce0e5494ac04d3d79de191c83d7
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../window-managers/wayfire/default.nix       | 18 +++-----
 .../window-managers/wayfire/wcm/default.nix   | 43 +++++++++++++++++++
 .../wayfire/wfshell/default.nix               | 43 +++++++++++++++++++
 .../libraries/wfconfig/default.nix            | 35 +++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 ++---
 6 files changed, 140 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/window-managers/wayfire/wcm/default.nix
 create mode 100644 pkgs/applications/window-managers/wayfire/wfshell/default.nix
 create mode 100644 pkgs/development/libraries/wfconfig/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8a2be1de2348..0cffa4a28801 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3777,6 +3777,12 @@
       fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";
     }];
   };
+  ishan = {
+    name = "Ishan Agarwal";
+    github = "ishan9299";
+    githubId = "47824004";
+    email = "ishan365.ia@gmail.com";
+  };
   ivan = {
     email = "ivan@ludios.org";
     github = "ivan";
diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index c7859924e0e6..1d6d6586d4e7 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -1,47 +1,43 @@
 { stdenv, fetchFromGitHub
-, meson, pkgconfig, ninja
+, meson, pkg-config, ninja
 , wayland, wayland-protocols
 , cairo, glm
 , libevdev, freetype, libinput
 , pixman, libxkbcommon, libdrm
 , libjpeg, libpng
-, libGL, mesa
+, libGL, mesa, wf-config
 , libcap, xcbutilerrors, xcbutilwm, libxml2
-, buildDocs ? true
 }:
 
 stdenv.mkDerivation rec {
   pname = "wayfire";
-  version = "8aa8260972edaba6d237e1a61217a4d2303edc3e";
+  version = "ee9c9d708065f6b17df4fa454e6741bed10899d4";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire";
     rev = version;
-    sha256 = "sha256-r9k8e0LCDxr8tEZvcBbkvZ2RqcKXYX+/fxalKoqT15U=";
+    sha256 = "sha256-zKaZr/tBTeMUeqgxSLKe+/rW+JGon+MzBzP3mnZh96E=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ pkgconfig meson ninja ];
+  nativeBuildInputs = [ pkg-config meson ninja ];
   buildInputs = [
-    # egl glesv2
     wayland wayland-protocols
     cairo glm
     libevdev freetype libinput
     pixman libxkbcommon libdrm
     libjpeg libpng
-    libGL mesa
+    libGL mesa wf-config
     libcap xcbutilerrors xcbutilwm libxml2
   ];
   mesonFlags = [
     "-Duse_system_wlroots=disabled"
-    "-Duse_system_wfconfig=disabled"
+    "-Duse_system_wfconfig=enabled"
     "-Dwlroots:logind-provider=systemd"
     "-Dwlroots:libseat=disabled"
   ];
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "3D wayland compositor";
     homepage    = "https://wayfire.org/";
diff --git a/pkgs/applications/window-managers/wayfire/wcm/default.nix b/pkgs/applications/window-managers/wayfire/wcm/default.nix
new file mode 100644
index 000000000000..083e6b21042e
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wcm/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, meson, ninja
+, fetchFromGitHub, wayfire
+, wf-shell, pkg-config
+, libevdev, wayland
+, wayland-protocols
+, libxml2, gtk3, glm
+, wf-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wcm";
+  version = "5d935e0727ab976c85690669083addc9c21ee298";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Nrz/Em80+C8uTUf0+Ny/WLcMKFVRKAzXaeIp3m7NsnU=";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [
+    wayfire wf-shell
+    libevdev wayland
+    wayland-protocols
+    libxml2 gtk3 glm
+    wf-config
+  ];
+
+  mesonFlags = [
+    "-Dwf_shell=enabled"
+    "-Dwayfire_config_file_path=~/.config/wayfire.ini"
+    "-Dwf_shell_config_file_path=~/.config/wf-shell.ini"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Wayfire Config Manager";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ishan9299 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/window-managers/wayfire/wfshell/default.nix b/pkgs/applications/window-managers/wayfire/wfshell/default.nix
new file mode 100644
index 000000000000..cad0d28e40ea
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wfshell/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub
+, meson, ninja, pkgconfig
+, wayland, wayland-protocols
+, gtkmm3, wayfire, alsaLib
+, gtk-layer-shell, librsvg
+, libpulseaudio, glm, wf-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wf-shell";
+  version = "3fed0524897f297bc4e7c49049c6b4221a2ff417";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Ci66TOTyWZZ14VPJz3pvi+mI9EtCPMveDm5NS97l+Y4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+  buildInputs = [
+    alsaLib glm gtkmm3
+    gtk-layer-shell
+    libpulseaudio
+    wayland librsvg
+    wayland-protocols
+    wayfire wf-config
+  ];
+
+  mesonFlags = [
+    "-Dpulse=enabled"
+    "-Dwayland-logout=true"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A GTK3-based panel for wayfire";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ishan9299 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/wfconfig/default.nix b/pkgs/development/libraries/wfconfig/default.nix
new file mode 100644
index 000000000000..4bbdcc7e4f60
--- /dev/null
+++ b/pkgs/development/libraries/wfconfig/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, glm, libxml2, libevdev
+, meson, pkg-config, ninja
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "wf-config";
+  version = "ec865db3cf932f530adbdd1ea8d1e5b00d25f7a9";
+
+  src = fetchFromGitHub {
+    owner = "ammen99";
+    repo = "wf-config";
+    rev = version;
+    sha256 = "sha256-JSWdr+Q7kNByKMd6nB3ep/7U87hMSWqgbhYRFGP7Lqw=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+
+  buildInputs = [
+    glm
+    libxml2
+    libevdev
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A library for managing configuration files, written for wayfire";
+    homepage    = "https://wayfire.org/";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ ishan9299 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f53b3a169315..a900545098d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15471,6 +15471,8 @@ in
 
   mkLibsForQt5 = self: with self; {
 
+  wf-config = callPackage ../development/libraries/wfconfig {};
+
     ### KDE FRAMEWORKS
 
     inherit (kdeFrameworks.override { libsForQt5 = self; })
@@ -24891,6 +24893,10 @@ in
 
   xkbmon = callPackage ../applications/misc/xkbmon { };
 
+  wayfire = callPackage ../applications/window-managers/wayfire {};
+  wcm = callPackage ../applications/window-managers/wayfire/wcm {};
+  wf-shell = callPackage ../applications/window-managers/wayfire/wfshell {};
+
   win-spice = callPackage ../applications/virtualization/driver/win-spice { };
   win-virtio = callPackage ../applications/virtualization/driver/win-virtio { };
   win-qemu = callPackage ../applications/virtualization/driver/win-qemu { };
@@ -28753,9 +28759,4 @@ in
 
   lc3tools = callPackage ../development/tools/lc3tools {};
 
-  wayfire = callPackage ../applications/window-managers/wayfire {};
-  wf-shell = callPackage ../applications/window-managers/wayfire/shell.nix {};
-  wcm = callPackage ../applications/window-managers/wayfire/wcm.nix {};
-  # wayfire-plugins-extra = callPackage ../applications/window-managers/wayfire/plugins.nix {};
-
 }
