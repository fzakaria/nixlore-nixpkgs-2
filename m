From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.osmnx: 1.2.2 -> 1.2.3
Date: Fri, 23 Dec 2022 20:17:15 +0000
Message-ID: <207463.patch.8964ec99c4a9@nixpkgs.nixlore.dev>
In-Reply-To: <207463@nixpkgs.nixlore.dev>
References: <207463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207463/commits/8964ec99c4a900384132f4c93d71b2626d054a44
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gboeing/osmnx/blob/v1.2.3/CHANGELOG.md
---
 .../python-modules/osmnx/default.nix          | 53 +++++++++++++++----
 1 file changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
index 9f26c06eaf3a..74d7b8016008 100755
--- a/pkgs/development/python-modules/osmnx/default.nix
+++ b/pkgs/development/python-modules/osmnx/default.nix
@@ -1,26 +1,57 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, geopandas, matplotlib, networkx, numpy
-, pandas, requests, Rtree, shapely, folium, scikit-learn, scipy, gdal, rasterio}:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, geopandas
+, matplotlib
+, networkx
+, numpy
+, pandas
+, pyproj
+, requests
+, Rtree
+, shapely
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "osmnx";
-  version = "1.2.2";
-  disabled = pythonOlder "3.8";
+  version = "1.2.3";
+  disabled = pythonOlder "3.9";
+
+  format = "setuptools";
 
   src = fetchFromGitHub {
-    owner  = "gboeing";
-    repo   = pname;
-    rev    = "v${version}";
-    sha256 = "sha256-+dUv1QrUmCIOCyUyjYX1kJtZrPuSp3t9xz/sRV7ppgA=";
+    owner = "gboeing";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-W/L5FBo1PYE8zkaUO2a5d+f0laCklrIRVKaaMQyB+tM=";
   };
 
-  propagatedBuildInputs = [ geopandas matplotlib networkx numpy pandas requests Rtree shapely folium scikit-learn scipy gdal rasterio ];
+  propagatedBuildInputs = [
+    geopandas
+    matplotlib
+    networkx
+    numpy
+    pandas
+    pyproj
+    requests
+    Rtree
+    shapely
+  ];
 
   # requires network
-  doCheck = false;
+  #doCheck = false;
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "osmnx" ];
 
   meta = with lib; {
-    description = "A package to easily download, construct, project, visualize, and analyze complex street networks from OpenStreetMap with NetworkX.";
+    changelog = "https://github.com/gboeing/osmnx/blob/${src.rev}/CHANGELOG.md";
+    description = "Retrieve, model, analyze, and visualize OpenStreetMap street networks and other spatial data";
     homepage = "https://github.com/gboeing/osmnx";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
