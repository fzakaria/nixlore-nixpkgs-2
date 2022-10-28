From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.distro: 1.7.0 -> 1.8.0
Date: Fri, 28 Oct 2022 07:25:16 +0000
Message-ID: <198224.patch.103cd4e56362@nixpkgs.nixlore.dev>
In-Reply-To: <198224@nixpkgs.nixlore.dev>
References: <198224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198224/commits/103cd4e56362145edff64b19affed027f8cc0dcf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distro/default.nix         | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/distro/default.nix b/pkgs/development/python-modules/distro/default.nix
index deee452ae1b4..f41913659adb 100644
--- a/pkgs/development/python-modules/distro/default.nix
+++ b/pkgs/development/python-modules/distro/default.nix
@@ -1,23 +1,38 @@
-{ lib, fetchPypi, buildPythonPackage }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, setuptools
+}:
 
 buildPythonPackage rec {
   pname = "distro";
-  version = "1.7.0";
+  version = "1.8.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-FRrsz2DCFkApMrUuQO5HepOfjViJiSc3igKrvoUsHDk=";
+    sha256 = "sha256-AuER0dxqUKu47ta/McPkjtiwgw0eoqG3jGF2XCUT/dg=";
   };
 
-  # tests are very targeted at individual linux distributions
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  # Tests are very targeted at individual Linux distributions
   doCheck = false;
 
-  pythonImportsCheck = [ "distro" ];
+  pythonImportsCheck = [
+    "distro"
+  ];
 
   meta = with lib; {
+    description = "Library to gather information about the OS it runs on";
     homepage = "https://github.com/nir0s/distro";
-    description = "Linux Distribution - a Linux OS platform information API.";
     license = licenses.asl20;
     maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
   };
 }
