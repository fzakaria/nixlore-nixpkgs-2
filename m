From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] wayfire: init at master
Date: Sat, 05 Dec 2020 13:04:19 +0000
Message-ID: <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970/commits/4e4d806d17303e58cdd0b1f4ccd73d15698bde87
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../window-managers/wayfire/default.nix       |  5 +-
 .../window-managers/wayfire/plugins.nix       | 55 +++++++++++++++++++
 .../window-managers/wayfire/shell.nix         | 44 +++++++++++++++
 .../window-managers/wayfire/wcm.nix           | 36 ++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 6 files changed, 148 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/window-managers/wayfire/plugins.nix
 create mode 100644 pkgs/applications/window-managers/wayfire/shell.nix
 create mode 100644 pkgs/applications/window-managers/wayfire/wcm.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3454dc71997c..8a2be1de2348 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10106,4 +10106,9 @@
     github = "zupo";
     githubId = 311580;
   };
+  ishan = {
+    name = "Ishan Agarwal";
+    email = "ishan365.ia@gmail.com";
+    github = "ishan9299";
+    githubId = 47824004;
 }
diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index 75eefa2c2d4c..c7859924e0e6 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -11,15 +11,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   pname = "wayfire";
-  version = "0.6.0";
+  version = "8aa8260972edaba6d237e1a61217a4d2303edc3e";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wayfire";
     rev = version;
-    sha256 = "0000000000000000000000000000000000000000000000000000";
+    sha256 = "sha256-r9k8e0LCDxr8tEZvcBbkvZ2RqcKXYX+/fxalKoqT15U=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
new file mode 100644
index 000000000000..6f8cab14e8c2
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -0,0 +1,55 @@
+{ stdenv, meson, ninja
+, fetchFromGitHub, wayfire, pkgconfig
+, wlroots, wayland, wayland-protocols
+, cairo, glibmm, iio-sensor-proxy
+, libxkbcommon, glm, librsvg
+, boost, gtkmm3, udev
+, libinput
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wayfire-plugins-extra";
+  version = "b2036fc4e5935bf459b1779b89b59a73be92da9f";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wayfire-plugins-extra";
+    rev = version;
+    sha256 = "sha256-u1gOd6Sp2hDgOA+gln6C+ADyzrI0HrGQFu5L0zFpZuE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkgconfig meson ninja ];
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayfire
+    wlroots
+    cairo
+    glibmm
+    iio-sensor-proxy
+    libxkbcommon
+    glm
+    librsvg
+    boost
+    gtkmm3
+    udev
+    libinput
+  ];
+
+  mesonFlags = [
+    "-Denable_nk=true"
+    "-Denable_dbus=true"
+    "-Denable_windecor=true"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "3D wayland compositor";
+    homepage    = "https://wayfire.org/";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ ishan9299 ];
+  };
+}
diff --git a/pkgs/applications/window-managers/wayfire/shell.nix b/pkgs/applications/window-managers/wayfire/shell.nix
new file mode 100644
index 000000000000..79f23a7339f6
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/shell.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchFromGitHub
+, meson, ninja, pkgconfig
+, wayland, wayland-protocols
+, gtkmm3, wayfire, alsaLib
+, gtk-layer-shell, librsvg
+, libpulseaudio, glm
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
+    wayfire
+  ];
+
+  enableParallelBuilding = true;
+
+  mesonFlags = [
+    "-Dpulse=enabled" "-Dwayland-logout=true"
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
diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
new file mode 100644
index 000000000000..67515516c7de
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wcm.nix
@@ -0,0 +1,36 @@
+{ stdenv, meson, ninja
+, fetchFromGitHub, wayfire
+, wf-shell, pkgconfig
+, libevdev, wayland
+, wayland-protocols
+, libxml2, gtk3, glm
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
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+  buildInputs = [
+    wayfire wf-shell
+    libevdev wayland
+    wayland-protocols
+    libxml2 gtk3 glm
+  ];
+
+
+  meta = with stdenv.lib; {
+    description = "Wayfire Config Manager";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ishan9299 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 512ba7617d6b..f53b3a169315 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28752,4 +28752,10 @@ in
   psftools = callPackage ../os-specific/linux/psftools {};
 
   lc3tools = callPackage ../development/tools/lc3tools {};
+
+  wayfire = callPackage ../applications/window-managers/wayfire {};
+  wf-shell = callPackage ../applications/window-managers/wayfire/shell.nix {};
+  wcm = callPackage ../applications/window-managers/wayfire/wcm.nix {};
+  # wayfire-plugins-extra = callPackage ../applications/window-managers/wayfire/plugins.nix {};
+
 }
