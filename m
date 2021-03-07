From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/81] pythonPackages.dask-image: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:13:08 +0000
Message-ID: <115303.patch.ca79e47be202@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/ca79e47be202cb81f988b1d4e526cc2c771753df
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-image/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index a68c86538ee1..2a12fb07e445 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -5,7 +5,7 @@
 , numpy, toolz # dask[array]
 , scipy
 , pims
-, pytest
+, pytestCheckHook
 , pytest-flake8
 , scikitimage
 }:
@@ -20,9 +20,11 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ pytest-flake8 ];
+
   propagatedBuildInputs = [ dask numpy toolz scipy pims ];
+
   checkInputs = [
-    pytest
+    pytestCheckHook
     scikitimage
   ];
 
@@ -34,9 +36,10 @@ buildPythonPackage rec {
   '';
 
   # scikit.external is not exported
-  checkPhase = ''
-    pytest --ignore=tests/test_dask_image/
-  '';
+  disabledTestPaths = [
+    "tests/test_dask_image"
+  ];
+
   pythonImportsCheck = [ "dask_image" ];
 
   meta = with lib; {
