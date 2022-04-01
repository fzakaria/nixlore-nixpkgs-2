From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.atomman: 1.4.3 -> 1.4.4
Date: Fri, 01 Apr 2022 19:22:47 +0000
Message-ID: <166860.patch.fbdd16809b2c@nixpkgs.nixlore.dev>
In-Reply-To: <166860@nixpkgs.nixlore.dev>
References: <166860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166860/commits/fbdd16809b2c46fea130f3c7cabac09c1f73b16c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atomman/default.nix         | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 7f5b08fd4fe3..7e1738ad33ad 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -1,4 +1,5 @@
 { lib
+, ase
 , buildPythonPackage
 , cython
 , datamodeldict
@@ -7,17 +8,19 @@
 , numericalunits
 , numpy
 , pandas
+, phonopy
 , potentials
+, pymatgen
 , pytest
 , pythonOlder
+, requests
 , scipy
 , toolz
 , xmltodict
-, python
 }:
 
 buildPythonPackage rec {
-  version = "1.4.3";
+  version = "1.4.4";
   pname = "atomman";
   format = "setuptools";
 
@@ -27,7 +30,7 @@ buildPythonPackage rec {
     owner = "usnistgov";
     repo = "atomman";
     rev = "v${version}";
-    sha256 = "sha256-is47O59Pjrh9tPC1Y2+DVVcHbxmcjUOFOVGnNHuURoM=";
+    hash = "sha256-iLAB0KMtrTCyGpx+81QfHDPVDhq8OA6CDL/ipVRpyo0=";
   };
 
   propagatedBuildInputs = [
@@ -38,19 +41,24 @@ buildPythonPackage rec {
     numpy
     pandas
     potentials
+    requests
     scipy
     toolz
     xmltodict
   ];
 
   checkInputs = [
+    ase
+    phonopy
+    pymatgen
     pytest
   ];
 
   checkPhase = ''
     # pytestCheckHook doesn't work
-    py.test tests -k "not test_rootdir and not test_version \
-      and not test_atomic_mass and not imageflags"
+    pytest tests -k "not test_rootdir and not test_version \
+      and not test_atomic_mass and not imageflags" \
+      --ignore tests/plot/test_interpolate.py
   '';
 
   pythonImportsCheck = [
