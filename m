From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.lightgbm: 3.3.5 -> 4.0.0
Date: Fri, 18 Aug 2023 09:23:41 +0000
Message-ID: <249919.patch.6d57518956ac@nixpkgs.nixlore.dev>
In-Reply-To: <249919@nixpkgs.nixlore.dev>
References: <249919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249919/commits/6d57518956acae23527a8b742a3e3df30ebab6fd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/LightGBM/compare/v3.3.5...v4.0.0

Changelog: https://github.com/microsoft/LightGBM/releases/tag/v4.0.0
---
 .../python-modules/lightgbm/default.nix       | 45 +++++++++++++------
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 38ec2aaa5b40..d5d378d38d2f 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -3,12 +3,17 @@
 , buildPythonPackage
 , fetchPypi
 , cmake
+, ninja
+, dask
 , numpy
-, scipy
+, pandas
+, pathspec
+, pyproject-metadata
+, scikit-build-core
 , scikit-learn
+, scipy
 , llvmPackages ? null
 , pythonOlder
-, python
 , ocl-icd
 , opencl-headers
 , boost
@@ -17,18 +22,22 @@
 
 buildPythonPackage rec {
   pname = "lightgbm";
-  version = "3.3.5";
-  format = "setuptools";
+  version = "4.0.0";
+  format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ELj73PhR5PaKHwLzjZm9xEx8f7mxpi3PkkoNKf9zOVw=";
+    hash = "sha256-A9GzkDqlHNml45ZZQSNvKnv1pp16dgWdv2j9m0/JLY8=";
   };
 
   nativeBuildInputs = [
     cmake
+    ninja
+    pathspec
+    pyproject-metadata
+    scikit-build-core
   ];
 
   dontUseCmakeConfigure = true;
@@ -44,16 +53,26 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     scipy
-    scikit-learn
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    ${python.pythonForBuild.interpreter} setup.py bdist_wheel ${lib.optionalString gpuSupport "--gpu"}
+  pipBuildFlags = lib.optionals gpuSupport [
+    "--config-settings=cmake.define.USE_GPU=ON"
+  ];
 
-    runHook postBuild
-  '';
+  passthru.optional-dependencies = {
+    dask = [
+      dask
+      pandas
+    ] ++ dask.optional-dependencies.array
+      ++ dask.optional-dependencies.dataframe
+      ++ dask.optional-dependencies.distributed;
+    pandas = [
+      pandas
+    ];
+    scikit-learn = [
+      scikit-learn
+    ];
+  };
 
   postConfigure = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69007159a980..3f152cbcb75a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6031,7 +6031,9 @@ self: super: with self; {
 
   lifelines = callPackage ../development/python-modules/lifelines { };
 
-  lightgbm = callPackage ../development/python-modules/lightgbm { };
+  lightgbm = callPackage ../development/python-modules/lightgbm {
+    inherit (pkgs) cmake ninja;
+  };
 
   lightning-utilities  = callPackage ../development/python-modules/lightning-utilities { };
 
