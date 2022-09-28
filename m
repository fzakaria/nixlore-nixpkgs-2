From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.sphinxcontrib-autoapi: update disabled
Date: Wed, 28 Sep 2022 09:37:11 +0000
Message-ID: <193306.patch.7b62aa0aa4bf@nixpkgs.nixlore.dev>
In-Reply-To: <193306@nixpkgs.nixlore.dev>
References: <193306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193306/commits/7b62aa0aa4bfd78d4fa34cc1a1b75946031ac32c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to pytestCheckHook
- add pythonImportsCheck
---
 .../sphinxcontrib-autoapi/default.nix         | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
index c53a318a7fe7..26b50d1cb773 100644
--- a/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
@@ -1,45 +1,52 @@
-{ stdenv
-, lib
+{ lib
+, astroid
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
-, astroid
 , jinja2
-, sphinx
+, mock
+, pytestCheckHook
+, pythonOlder
 , pyyaml
+, sphinx
+, stdenv
 , unidecode
-, mock
-, pytest
 }:
 
 buildPythonPackage rec {
   pname = "sphinx-autoapi";
-  version = "2.0.0";
-  disabled = pythonOlder "3.6";
+  version = "1.9.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-l9zxtbVM0Njv74Z1lOSk8+LTosDsHlqJHgphvHcEYAY=";
+    hash = "sha256-yJfqM33xatDN4wfL3+K+ziB3iN3hWH+k/IuFfR/F3Lo=";
   };
 
-  propagatedBuildInputs = [ astroid jinja2 pyyaml sphinx unidecode ];
+  propagatedBuildInputs = [
+    astroid
+    jinja2
+    pyyaml
+    sphinx
+    unidecode
+  ];
 
   checkInputs = [
     mock
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    pytest
-  '';
+  pythonImportsCheck = [
+    "autoapi"
+  ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     homepage = "https://github.com/readthedocs/sphinx-autoapi";
     description = "Provides 'autodoc' style documentation";
     longDescription = "Sphinx AutoAPI provides 'autodoc' style documentation for multiple programming languages without needing to load, run, or import the project being documented.";
     license = licenses.mit;
     maintainers = with maintainers; [ karolchmist ];
+    broken = stdenv.isDarwin;
   };
-
 }
