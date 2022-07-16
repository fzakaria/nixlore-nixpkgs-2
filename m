From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.cx_Freeze: 6.10 -> 6.11.1
Date: Sat, 16 Jul 2022 09:26:26 +0000
Message-ID: <181706.patch.83f3725ec6af@nixpkgs.nixlore.dev>
In-Reply-To: <181706@nixpkgs.nixlore.dev>
References: <181706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181706/commits/83f3725ec6af853e8570818150a5eeb0ad80163d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cx_freeze/default.nix      | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cx_freeze/default.nix b/pkgs/development/python-modules/cx_freeze/default.nix
index bce1a33a36fa..6f0d8055aab5 100644
--- a/pkgs/development/python-modules/cx_freeze/default.nix
+++ b/pkgs/development/python-modules/cx_freeze/default.nix
@@ -1,15 +1,33 @@
-{ stdenv, lib, buildPythonPackage, pythonOlder, fetchPypi, ncurses, importlib-metadata }:
+{ stdenv
+, lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, ncurses
+, setuptools
+, importlib-metadata }:
 
 buildPythonPackage rec {
   pname = "cx_Freeze";
-  version = "6.10";
+  version = "6.11.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-5bcb9XuYgawUL76+riyLDTKUtW9uSKtkAyMh47Giuic=";
+    sha256 = "sha256-jzowyeM5TykGVeNG07RgkQZWswrGNHqHSZu1rTZcbnw=";
   };
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.6";
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "setuptools>=59.0.1,<=60.10.0" "setuptools"
+    substituteInPlace requirements-dev.txt \
+      --replace "setuptools>=59.0.1,<=60.10.0" "setuptools"
+    substituteInPlace setup.cfg \
+      --replace "setuptools>=59.0.1,<=60.10.0" "setuptools"
+    substituteInPlace pyproject.toml \
+      --replace "setuptools>=51.0.0,<=60.10.0" "setuptools"
+  '';
 
   propagatedBuildInputs = [
     importlib-metadata # upstream has this for 3.8 as well
