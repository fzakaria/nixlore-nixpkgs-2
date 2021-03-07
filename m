From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.datashader: format, dask with extra "complete", switch to pytestCheckHook
Date: Sun, 07 Mar 2021 20:43:51 +0000
Message-ID: <115360.patch.e769eec5f142@nixpkgs.nixlore.dev>
In-Reply-To: <115360@nixpkgs.nixlore.dev>
References: <115360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115360/commits/e769eec5f142b53be442f80bd43ad75208fdf2f1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datashader/default.nix     | 34 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 2b11b1ea2737..ecd244b43a62 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -19,14 +19,14 @@
 , requests
 , scikitimage
 , scipy
-, pytest
+, pytestCheckHook
 , pytest-benchmark
 , flake8
 , nbsmoke
 , fastparquet
 , testpath
 , nbconvert
-, pytest_xdist
+, pytest-xdist
 }:
 
 buildPythonPackage rec {
@@ -37,12 +37,15 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "b1f80415f72f92ccb660aaea7b2881ddd35d07254f7c44101709d42e819d6be6";
   };
-  patches = [ (fetchpatch {
-    # Unpins pyct==0.46 (Sep. 11, 2020).
-    # Will be incorporated into the next datashader release after 0.11.1
-    url = "https://github.com/holoviz/datashader/pull/960/commits/d7a462fa399106c34fd0d44505a8a73789dbf874.patch";
-    sha256 = "1wqsk9dpxnkxr49fa7y5q6ahin80cvys05lnirs2w2p1dja35y4x";
-  })];
+
+  patches = [
+    (fetchpatch {
+      # Unpins pyct==0.46 (Sep. 11, 2020).
+      # Will be incorporated into the next datashader release after 0.11.1
+      url = "https://github.com/holoviz/datashader/pull/960/commits/d7a462fa399106c34fd0d44505a8a73789dbf874.patch";
+      sha256 = "1wqsk9dpxnkxr49fa7y5q6ahin80cvys05lnirs2w2p1dja35y4x";
+    })
+  ];
 
   propagatedBuildInputs = [
     dask
@@ -66,9 +69,9 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     pytest-benchmark
-    pytest_xdist # not needed
+    pytest-xdist # not needed
     flake8
     nbsmoke
     fastparquet
@@ -77,9 +80,14 @@ buildPythonPackage rec {
   ];
 
   # dask doesn't do well with large core counts
-  checkPhase = ''
-    pytest -n $NIX_BUILD_CORES datashader -k 'not dask.array and not test_simple_nested'
-  '';
+  # checkPhase = ''
+  #   pytest -n $NIX_BUILD_CORES datashader -k 'not dask.array and not test_simple_nested'
+  # '';
+
+  pytestFlagsArray = [
+    "-n $NIX_BUILD_CORES"
+    "datashader"
+  ];
 
   meta = with lib; {
     description = "Data visualization toolchain based on aggregating into a grid";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf34e762cc8b..d72c523d3f97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1656,7 +1656,9 @@ in {
 
   datasette = callPackage ../development/python-modules/datasette { };
 
-  datashader = callPackage ../development/python-modules/datashader { };
+  datashader = callPackage ../development/python-modules/datashader {
+    dask = self.dask.override { withExtraComplete = true; };
+  };
 
   datashape = callPackage ../development/python-modules/datashape { };
 
