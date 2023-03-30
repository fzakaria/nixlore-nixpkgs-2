From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.mkdocs-jupyter: 0.22.0 -> 0.24.1
Date: Thu, 30 Mar 2023 10:25:35 +0000
Message-ID: <223896.patch.486e3211dc04@nixpkgs.nixlore.dev>
In-Reply-To: <223896@nixpkgs.nixlore.dev>
References: <223896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223896/commits/486e3211dc047cb1fec97ee6f9ae67b36a84522b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/danielfrg/mkdocs-jupyter/blob/0.24.1/CHANGELOG.md
---
 .../python-modules/mkdocs-jupyter/default.nix | 37 +++++++++++++------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
index d187280d3a92..fb0640719d5a 100644
--- a/pkgs/development/python-modules/mkdocs-jupyter/default.nix
+++ b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
@@ -1,43 +1,56 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
+, hatchling
 , ipykernel
 , jupytext
-, lib
 , mkdocs
 , mkdocs-material
 , nbconvert
 , pygments
 , pytestCheckHook
-, pytest-cov
+, pythonOlder
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
   pname = "mkdocs-jupyter";
-  version = "0.22.0";
+  version = "0.24.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-WFzGm+pMufr2iYExl43JqbIlCR7UtghPWrZWUqXhIYU=";
+    pname = "mkdocs_jupyter";
+    inherit version;
+    hash = "sha256-lncDf7fpMSaPPfdZn8CCjCYSR989FXW87TILqLfR1G0=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace "nbconvert>=6.2.0,<7.0.0" "nbconvert>=6.2.0"
+    sed -i "/--cov/d" pyproject.toml
     substituteInPlace mkdocs_jupyter/tests/test_base_usage.py \
-          --replace "[\"mkdocs\"," "[\"${mkdocs.out}/bin/mkdocs\","
+      --replace "[\"mkdocs\"," "[\"${mkdocs.out}/bin/mkdocs\","
   '';
 
+  pythonRelaxDeps = [
+    "nbconvert"
+  ];
+
+  nativeBuildInputs = [
+    hatchling
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
-    nbconvert
+    ipykernel
     jupytext
     mkdocs
     mkdocs-material
+    nbconvert
     pygments
-    ipykernel
   ];
 
   nativeCheckInputs = [
-    pytest-cov
     pytestCheckHook
   ];
 
