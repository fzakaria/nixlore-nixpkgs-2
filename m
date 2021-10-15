From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] plover: removed old python2 version
Date: Fri, 15 Oct 2021 19:20:31 +0000
Message-ID: <141794.patch.71954f4bb0d4@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/71954f4bb0d40edf23e6566ce24f7055d8e449e5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 64 +++++++++++------------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 31 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 68721c846f74..1ee924c5a558 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,39 +1,15 @@
-{ lib, fetchurl, python27Packages, python3Packages, wmctrl,
-  qtbase, mkDerivationWith }:
+{ fetchurl
+, lib
+, mkDerivationWith
+, python3Packages
+}:
 
-{
-  stable = with python27Packages; buildPythonPackage rec {
-    pname = "plover";
-    version = "3.1.1";
-
-    meta = with lib; {
-      description = "OpenSteno Plover stenography software";
-      maintainers = with maintainers; [ twey kovirobi ];
-      license     = licenses.gpl2;
-    };
-
-    src = fetchurl {
-      url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
-      sha256 = "1hdg5491phx6svrxxsxp8v6n4b25y7y4wxw7x3bxlbyhaskgj53r";
-    };
-
-    nativeBuildInputs     = [ setuptools-scm ];
-    buildInputs           = [ pytest mock ];
-    propagatedBuildInputs = [
-      six setuptools pyserial appdirs hidapi wxPython xlib wmctrl dbus-python
-    ];
-  };
+with { inherit (python3Packages) buildPythonPackage pytestCheckHook mock Babel pyqt5 xlib pyserial appdirs wcwidth setuptools; };
 
-  dev = with python3Packages; mkDerivationWith buildPythonPackage rec {
+mkDerivationWith buildPythonPackage rec {
     pname = "plover";
     version = "4.0.0.dev10";
 
-    meta = with lib; {
-      description = "OpenSteno Plover stenography software";
-      maintainers = with maintainers; [ twey kovirobi ];
-      license     = licenses.gpl2;
-    };
-
     src = fetchurl {
       url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
       sha256 = "sha256-Eun+ZgmOIjYw6FS/2OGoBvYh52U/Ue0+NtIqrvV2Tqc=";
@@ -43,13 +19,33 @@
     # sed on many of the platforms Plover builds for
     postPatch = "sed -i /PyQt5/d setup.cfg";
 
-    checkInputs           = [ pytest mock ];
-    propagatedBuildInputs = [ Babel pyqt5 xlib pyserial appdirs wcwidth setuptools ];
+    propagatedBuildInputs = [
+      Babel
+      pyqt5
+      xlib
+      pyserial
+      appdirs
+      wcwidth
+      setuptools
+    ];
 
     dontWrapQtApps = true;
 
+    checkInputs = [
+      pytestCheckHook
+      mock
+    ];
+
     preFixup = ''
       makeWrapperArgs+=("''${qtWrapperArgs[@]}")
     '';
-  };
+
+    pythonImportsCheck = [ "plover" ];
+
+    meta = with lib; {
+      description = "OpenSteno Plover stenography software";
+      homepage = "https://github.com/openstenoproject/plover/";
+      license     = licenses.gpl2;
+      maintainers = with maintainers; [ twey kovirobi ];
+    };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84fde7a05597..1a97a5644809 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27238,7 +27238,7 @@ with pkgs;
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
-  plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
+  plover = libsForQt5.callPackage ../applications/misc/plover { };
 
   plugin-torture = callPackage ../applications/audio/plugin-torture { };
 
