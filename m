From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xgboost: unbreak
Date: Tue, 02 Aug 2022 18:57:39 +0000
Message-ID: <184874.patch.0699899b87a3@nixpkgs.nixlore.dev>
In-Reply-To: <184874@nixpkgs.nixlore.dev>
References: <184874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184874/commits/0699899b87a337017f78af8acec5bea38c63012b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable remaining tests as these now access network
- add pythonImportsCheck
- unbreaks package on Python 3.10 due to removing broken datatables checkInput
---
 .../python-modules/xgboost/default.nix        | 45 +++++--------------
 1 file changed, 11 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
index f6c63db45051..ea8e8a569960 100644
--- a/pkgs/development/python-modules/xgboost/default.nix
+++ b/pkgs/development/python-modules/xgboost/default.nix
@@ -1,34 +1,22 @@
 { lib
 , buildPythonPackage
-, pytestCheckHook
+, pythonOlder
 , cmake
+, numpy
 , scipy
-, scikit-learn
 , stdenv
 , xgboost
-, pandas
-, matplotlib
-, graphviz
-, datatable
-, hypothesis
 }:
 
 buildPythonPackage {
   pname = "xgboost";
   inherit (xgboost) version src meta;
 
+  disabled = pythonOlder "3.8";
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ xgboost ];
-  propagatedBuildInputs = [ scipy ];
-  checkInputs = [
-    pytestCheckHook
-    scikit-learn
-    pandas
-    matplotlib
-    graphviz
-    datatable
-    hypothesis
-  ];
+  propagatedBuildInputs = [ numpy scipy ];
 
   # Override existing logic for locating libxgboost.so which is not appropriate for Nix
   prePatch = let
@@ -43,24 +31,13 @@ buildPythonPackage {
     cd python-package
   '';
 
-  preCheck = ''
-    ln -sf ../demo .
-    ln -s ${xgboost}/bin/xgboost ../xgboost
-  '';
+  # test setup tries to download test data with no option to disable
+  # (removing sklearn from checkInputs causes all previously enabled tests to be skipped)
+  # and are extremely cpu intensive anyway
+  doCheck = false;
 
-  # tests are extremely cpu intensive, only run basic tests to ensure package is working
-  pytestFlagsArray = ["../tests/python/test_basic.py"];
-  disabledTestPaths = [
-    # Requires internet access: https://github.com/dmlc/xgboost/blob/03cd087da180b7dff21bd8ef34997bf747016025/tests/python/test_ranking.py#L81
-    "../tests/python/test_ranking.py"
-  ];
-  disabledTests = [
-    "test_cli_binary_classification"
-    "test_model_compatibility"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # fails to connect to the com.apple.fonts daemon in sandboxed mode
-    "test_plotting"
-    "test_sklearn_plotting"
+  pythonImportsCheck = [
+    "xgboost"
   ];
 
   __darwinAllowLocalNetworking = true;
