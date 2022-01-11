From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plasma-applet-commandoutput: init at 2022-01-11
Date: Tue, 11 Jan 2022 09:08:28 +0000
Message-ID: <154485.patch.3754e71f71c2@nixpkgs.nixlore.dev>
In-Reply-To: <154485@nixpkgs.nixlore.dev>
References: <154485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154485/commits/3754e71f71c2adcfad12a0c37e95b291021b3ce8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../plasma-applet-commandoutput/cmake.patch   | 21 ++++++++++++++
 .../plasma-applet-commandoutput/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/misc/plasma-applet-commandoutput/cmake.patch
 create mode 100644 pkgs/applications/misc/plasma-applet-commandoutput/default.nix

diff --git a/pkgs/applications/misc/plasma-applet-commandoutput/cmake.patch b/pkgs/applications/misc/plasma-applet-commandoutput/cmake.patch
new file mode 100644
index 000000000000..5e1df14c609f
--- /dev/null
+++ b/pkgs/applications/misc/plasma-applet-commandoutput/cmake.patch
@@ -0,0 +1,21 @@
+diff -Naur org.kde.plasma.commandoutput/CMakeLists.txt org.kde.plasma.commandoutput.patch/CMakeLists.txt
+--- org.kde.plasma.commandoutput/CMakeLists.txt	1970-01-01 01:00:00.000000000 +0100
++++ org.kde.plasma.commandoutput.patch/CMakeLists.txt	2016-04-19 11:23:35.137866949 +0200
+@@ -0,0 +1,15 @@
++# Set minimum CMake version (required for CMake 3.0 or later)
++cmake_minimum_required(VERSION 2.8.12)
++
++# Use Extra CMake Modules (ECM) for common functionality.
++# See http://api.kde.org/ecm/manual/ecm.7.html
++# and http://api.kde.org/ecm/manual/ecm-kde-modules.7.html
++find_package(ECM REQUIRED NO_MODULE)
++# Needed by find_package(KF5Plasma) below.
++set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR} ${CMAKE_MODULE_PATH})
++
++# Locate plasma_install_package macro.
++find_package(KF5Plasma REQUIRED)
++
++# Add installatation target ("make install").
++plasma_install_package(package org.kde.plasma.commandoutput)
+
+
diff --git a/pkgs/applications/misc/plasma-applet-commandoutput/default.nix b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
new file mode 100644
index 000000000000..2485a0d114bd
--- /dev/null
+++ b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, plasma-pa, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "plasma-applet-commandoutput";
+  version = "2022-01-11";
+
+  src = fetchFromGitHub {
+    owner = "Zren";
+    repo = "plasma-applet-commandoutput";
+    rev = "d4c93a1fad82ff4d2fcc622f592b28a60878f49f";
+    sha256 = "0hg5i8yq159263yz7jyhpi893c5c2kl59w03p9nnpw656xr6102b";
+  };
+
+  # Adds the CMakeLists.txt not provided by upstream
+  patches = [ ./cmake.patch ];
+  postPatch = "rm build";
+  nativeBuildInputs = [ cmake extra-cmake-modules ];
+  buildInputs = [ plasma-framework kwindowsystem plasma-pa ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Run command every second and displays the output.";
+    homepage = "https://github.com/Zren/plasma-applet-commandoutput";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2189ee4ac55b..717c3c9b5a17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31433,6 +31433,8 @@ with pkgs;
 
   plasma-applet-volumewin7mixer = libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer { };
 
+  plasma-applet-commandoutput = libsForQt5.callPackage ../applications/misc/plasma-applet-commandoutput { };
+
   plasma-pass = libsForQt5.callPackage ../tools/security/plasma-pass { };
 
   inherit (callPackages ../applications/misc/redshift {
