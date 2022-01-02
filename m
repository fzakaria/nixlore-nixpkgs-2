From: "Jonas Bucher" <j.bucher.mn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pywm and newm: Fixes
Date: Sun, 02 Jan 2022 21:28:10 +0000
Message-ID: <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
In-Reply-To: <153264@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264/commits/df596ab630c60b4ecd16fc91b3e14a56687d86e2
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python imports and placing in all-packages.nix
---
 .../window-managers/newm/default.nix          | 13 +++++++---
 .../python-modules/pywm/default.nix           | 26 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  6 +++--
 3 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/window-managers/newm/default.nix b/pkgs/applications/window-managers/newm/default.nix
index 96451b305e2b..871dbbf34a50 100644
--- a/pkgs/applications/window-managers/newm/default.nix
+++ b/pkgs/applications/window-managers/newm/default.nix
@@ -1,11 +1,18 @@
 { lib,
 fetchFromGitHub,
-python3Packages,
+buildPythonApplication,
 bash,
+
 pywm,
+pycairo,
+psutil,
+websockets,
+python-pam,
+pyfiglet,
+fuzzywuzzy
 }:
 
-python3Packages.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "newm";
   version = "0.2";
 
@@ -16,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-0nAjQxcZIuenFddpXqfatEvekwTnGIQUzAyhziMJLR4=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     pywm
     pycairo
     psutil
diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
index a4a701a6aec2..631e443e8cc7 100644
--- a/pkgs/development/python-modules/pywm/default.nix
+++ b/pkgs/development/python-modules/pywm/default.nix
@@ -1,6 +1,7 @@
 { lib,
+pkgs,
+buildPythonPackage,
 fetchFromGitHub,
-python3Packages,
 meson_0_60,
 ninja,
 pkg-config,
@@ -11,7 +12,6 @@ wayland,
 wayland-protocols,
 libinput,
 libxkbcommon,
-mesa,
 pixman,
 seatd,
 vulkan-loader,
@@ -19,10 +19,16 @@ xorg,
 libpng,
 libcap,
 ffmpeg,
-xwayland
+xwayland,
+
+imageio,
+numpy,
+pycairo,
+evdev,
+matplotlib
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pywm";
   version = "0.2";
 
@@ -56,10 +62,10 @@ python3Packages.buildPythonPackage rec {
     xorg.xcbutilerrors
     xorg.xcbutilimage
     xorg.libX11
-    mesa
     seatd
     xwayland
     vulkan-loader
+    pkgs.mesa # Prevent clash with python module mesa
 
     libpng
     ffmpeg
@@ -67,11 +73,11 @@ python3Packages.buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    python3Packages.imageio
-    python3Packages.numpy
-    python3Packages.pycairo
-    python3Packages.evdev
-    python3Packages.matplotlib
+    imageio
+    numpy
+    pycairo
+    evdev
+    matplotlib
   ];
 
   LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb87d5b71db7..b50ddf524333 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9020,6 +9020,8 @@ with pkgs;
 
   pystring = callPackage ../development/libraries/pystring {};
 
+  pywm = python3Packages.callPackage ../development/python-modules/pywm {};
+
   rbw = callPackage ../tools/security/rbw {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -18999,6 +19001,8 @@ with pkgs;
 
   nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
 
+  newm = python3Packages.callPackage ../applications/window-managers/newm {};
+
   newman = callPackage ../development/web/newman {};
 
   newt = callPackage ../development/libraries/newt { python = python3; };
@@ -34213,6 +34217,4 @@ with pkgs;
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
-  pywm = callPackage ../development/python-modules/pywm {};
-  newm = callPackage ../applications/window-managers/newm {};
 }
