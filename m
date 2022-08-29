From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapproxy: move to servers/geospatial
Date: Mon, 29 Aug 2022 04:35:34 +0000
Message-ID: <188761.patch.5e6302fadc36@nixpkgs.nixlore.dev>
In-Reply-To: <188761@nixpkgs.nixlore.dev>
References: <188761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188761/commits/5e6302fadc369fb36d1308dcbd748e35e15f0e7c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mapproxy/default.nix  | 41 --------------------
 pkgs/servers/geospatial/mapproxy/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +-
 3 files changed, 43 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/mapproxy/default.nix
 create mode 100644 pkgs/servers/geospatial/mapproxy/default.nix

diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
deleted file mode 100644
index 75e7f64227bb..000000000000
--- a/pkgs/applications/misc/mapproxy/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, pkgs
-, python3
-}:
-
-with python3.pkgs;
-buildPythonApplication rec {
-  pname = "MapProxy";
-  version = "1.15.1";
-  src = fetchPypi {
-  inherit pname version;
-  sha256 = "sha256-SVKZDLH8IfdND0/BFj/lrqp7BNanpzkjuTxlSMGjuiY=";
-  };
-  prePatch = ''
-    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
-  '';
-  propagatedBuildInputs = [
-    boto3 # needed for caches service
-    pillow
-    pyyaml
-    pyproj
-    shapely
-    gdal
-    lxml
-    setuptools
-  ];
-  # Tests are disabled:
-  # 1) Dependency list is huge.
-  #    https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
-  #
-  # 2) There are security issues with package Riak
-  #    https://github.com/NixOS/nixpkgs/issues/33876
-  #    https://github.com/NixOS/nixpkgs/pull/56480
-  doCheck = false;
-  meta = with lib; {
-  description = "Open source proxy for geospatial data";
-  homepage = "https://mapproxy.org/";
-  license = licenses.asl20;
-  maintainers = with maintainers; [ rakesh4g ];
-  };
-}
diff --git a/pkgs/servers/geospatial/mapproxy/default.nix b/pkgs/servers/geospatial/mapproxy/default.nix
new file mode 100644
index 000000000000..75e7f64227bb
--- /dev/null
+++ b/pkgs/servers/geospatial/mapproxy/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, pkgs
+, python3
+}:
+
+with python3.pkgs;
+buildPythonApplication rec {
+  pname = "MapProxy";
+  version = "1.15.1";
+  src = fetchPypi {
+  inherit pname version;
+  sha256 = "sha256-SVKZDLH8IfdND0/BFj/lrqp7BNanpzkjuTxlSMGjuiY=";
+  };
+  prePatch = ''
+    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
+  '';
+  propagatedBuildInputs = [
+    boto3 # needed for caches service
+    pillow
+    pyyaml
+    pyproj
+    shapely
+    gdal
+    lxml
+    setuptools
+  ];
+  # Tests are disabled:
+  # 1) Dependency list is huge.
+  #    https://github.com/mapproxy/mapproxy/blob/master/requirements-tests.txt
+  #
+  # 2) There are security issues with package Riak
+  #    https://github.com/NixOS/nixpkgs/issues/33876
+  #    https://github.com/NixOS/nixpkgs/pull/56480
+  doCheck = false;
+  meta = with lib; {
+  description = "Open source proxy for geospatial data";
+  homepage = "https://mapproxy.org/";
+  license = licenses.asl20;
+  maintainers = with maintainers; [ rakesh4g ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 181ae50c8391..720f2c9cce5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4243,8 +4243,6 @@ with pkgs;
 
   mapcidr = callPackage ../tools/misc/mapcidr { };
 
-  mapproxy = callPackage ../applications/misc/mapproxy { };
-
   marl = callPackage ../development/libraries/marl {};
 
   marlin-calc = callPackage ../tools/misc/marlin-calc {};
@@ -23672,6 +23670,8 @@ with pkgs;
 
   mapcache = callPackage ../servers/geospatial/mapcache { };
 
+  mapproxy = callPackage ../servers/geospatial/mapproxy { };
+
   mapserver = callPackage ../servers/geospatial/mapserver { };
 
   martin = callPackage ../servers/geospatial/martin {
