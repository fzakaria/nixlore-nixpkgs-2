From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] python310Packages.napari: add missing inputs
Date: Fri, 24 Feb 2023 20:33:35 +0000
Message-ID: <218077.patch.9523ec0c7812@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/9523ec0c78126897dd44ad2a657390d4d169e63c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update postPatch section
---
 .../python-modules/napari/default.nix         | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 49bbca6ae8d2..0e4199947039 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -1,8 +1,10 @@
 { lib
 , mkDerivationWith
 , appdirs
+, app-model
 , buildPythonPackage
 , cachey
+, certifi
 , dask
 , docstring-parser
 , fetchFromGitHub
@@ -23,6 +25,7 @@
 , scikitimage
 , scipy
 , setuptools-scm
+, sphinx
 , superqt
 , tifffile
 , toolz
@@ -49,15 +52,24 @@ mkDerivationWith buildPythonPackage rec {
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "scikit-image>=0.19.1" "scikit-image" \
+      --replace "sphinx<5" "sphinx" \
+      --replace "vispy>=0.11.0,<0.12" "vispy"
+  '';
+
   nativeBuildInputs = [
     setuptools-scm
     wrapQtAppsHook
   ];
 
   propagatedBuildInputs = [
+    app-model
     appdirs
     cachey
-    dask.optional-dependencies.array
+    certifi
+    dask
     docstring-parser
     imageio
     jsonschema
@@ -74,6 +86,7 @@ mkDerivationWith buildPythonPackage rec {
     pyyaml
     scikitimage
     scipy
+    sphinx
     superqt
     tifffile
     toolz
@@ -81,13 +94,7 @@ mkDerivationWith buildPythonPackage rec {
     typing-extensions
     vispy
     wrapt
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "scikit-image>=0.19.1" "scikit-image" \
-      --replace "vispy>=0.10.0,<0.11" "vispy"
-  '';
+  ] ++ dask.optional-dependencies.array;
 
   dontUseSetuptoolsCheck = true;
 
