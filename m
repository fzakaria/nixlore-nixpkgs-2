From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.geopandas: 0.10.2 -> 0.11.0
Date: Sat, 09 Jul 2022 21:25:24 +0000
Message-ID: <180893.patch.30377e344cae@nixpkgs.nixlore.dev>
In-Reply-To: <180893@nixpkgs.nixlore.dev>
References: <180893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180893/commits/30377e344cae9ea1140a13ad11eb48d6c9252640
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geopandas/default.nix      | 64 +++++++++++--------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index 9bacb9fd818c..02601febe6a2 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -1,51 +1,63 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, fetchpatch, pythonOlder
-, pandas, shapely, fiona, pyproj
-, pytestCheckHook, Rtree }:
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, fiona
+, packaging
+, pandas
+, pyproj
+, pytestCheckHook
+, pythonOlder
+, Rtree
+, shapely
+}:
 
 buildPythonPackage rec {
   pname = "geopandas";
-  version = "0.10.2";
-  disabled = pythonOlder "3.6";
+  version = "0.11.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geopandas";
     rev = "v${version}";
-    sha256 = "14azl3gppqn90k8h4hpjilsivj92k6p1jh7mdr6p4grbww1b7sdq";
+    hash = "sha256-w3F2Uqr/+DdG2Td5YmHdF/LII2y29rQkGK5ooMUcfRk=";
   };
 
-  patches = [
-    # Fixes a test, will be included in the next release after 0.10.2
-    (fetchpatch {
-      url = "https://github.com/geopandas/geopandas/pull/2219/commits/ac67515c9df745b672cca1669adf05eaf5cb0f3b.patch";
-      sha256 = "sha256-XcaoFhD6Rq0nfEpMbOJiAWPbaPDrMwFwoyppayq8NHc=";
-    })
-    # 5 commits from post 0.10.2 that fix the test suite compatibility with pandas >=1.4
-    (fetchpatch {
-      url = "https://github.com/geopandas/geopandas/pull/2289.patch";
-      sha256 = "sha256-BcZVdaO/DdpZoVGUWaw9etFvvgwizAgrkaBISEOhV4A=";
-    })
-  ];
-
   propagatedBuildInputs = [
-    pandas
-    shapely
     fiona
+    packaging
+    pandas
     pyproj
+    shapely
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    Rtree
   ];
 
   doCheck = !stdenv.isDarwin;
+
   preCheck = ''
-    # Wants to write test files into $HOME.
-    export HOME="$TMPDIR"
+    export HOME=$(mktemp -d);
   '';
-  checkInputs = [ pytestCheckHook Rtree ];
+
   disabledTests = [
-    # requires network access
+    # Requires network access
     "test_read_file_remote_geojson_url"
     "test_read_file_remote_zipfile_url"
   ];
-  pytestFlagsArray = [ "geopandas" ];
+
+  pytestFlagsArray = [
+    "geopandas"
+  ];
+
+  pythonImportsCheck = [
+    "geopandas"
+  ];
 
   meta = with lib; {
     description = "Python geospatial data analysis framework";
