From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/79] pythonPackages.dask-image: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:02 +0000
Message-ID: <115365.patch.75c4ade53dbb@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/75c4ade53dbb35404ebb179fba42182ac22a773d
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
