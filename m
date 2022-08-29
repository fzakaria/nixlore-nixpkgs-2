From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.owslib: enable tests
Date: Mon, 29 Aug 2022 09:21:22 +0000
Message-ID: <188793.patch.4d6b57cc852a@nixpkgs.nixlore.dev>
In-Reply-To: <188793@nixpkgs.nixlore.dev>
References: <188793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188793/commits/4d6b57cc852a0fbdac5570e1f7d62b0444b965b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- update disabled
---
 .../python-modules/owslib/default.nix         | 60 +++++++++++++++----
 1 file changed, 48 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index c2783642b514..0a85af63814d 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -1,28 +1,64 @@
-{ lib, buildPythonPackage, fetchPypi, python-dateutil, requests, pytz, pyproj , pytest, pyyaml } :
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pyproj
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+, pytz
+, pyyaml
+, requests
+}:
+
 buildPythonPackage rec {
-  pname = "OWSLib";
-  version = "0.27.2";
+  pname = "owslib";
+  version = "0.26.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-4QKqJETf4MhDmrHhd2zA+kfOoowJuKKCEsiTxgF8F5s=";
+  src = fetchFromGitHub {
+    owner = "geopython";
+    repo = "OWSLib";
+    rev = version;
+    sha256 = "sha256-IVJMBpjpMHuvHnWwC7oA0ifkuAgYvwGdGDbkX62XEgs=";
   };
 
-  # as now upstream https://github.com/geopython/OWSLib/pull/824
+  propagatedBuildInputs = [
+    python-dateutil
+    pyproj
+    pytz
+    requests
+    pyyaml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   postPatch = ''
+    # Can be removed with the next release: https://github.com/geopython/OWSLib/pull/824
     substituteInPlace requirements.txt \
       --replace 'pyproj ' 'pyproj #'
+    # Remove coverage
+    rm tox.ini
   '';
 
-  buildInputs = [ pytest ];
-  propagatedBuildInputs = [ python-dateutil pyproj pytz requests pyyaml ];
+  pythonImportsCheck = [
+    "owslib"
+  ];
 
-  # 'tests' dir not included in pypy distribution archive.
-  doCheck = false;
+  disabledTests = [
+    # Tests require network access
+    "TestOffline"
+    "test_ows_interfaces_wcs"
+    "test_wmts_example_informatievlaanderen"
+  ];
 
   meta = with lib; {
     description = "client for Open Geospatial Consortium web service interface standards";
-    license = licenses.bsd3;
     homepage = "https://www.osgeo.org/projects/owslib/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
