From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.contourpy: 1.0.7 -> 1.1.0
Date: Fri, 18 Aug 2023 07:41:40 +0000
Message-ID: <249900.patch.2a4bcdf41d80@nixpkgs.nixlore.dev>
In-Reply-To: <249900@nixpkgs.nixlore.dev>
References: <249900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249900/commits/2a4bcdf41d80d731f0befb5c171a2e481a3a687c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/contourpy/contourpy/compare/refs/tags/v1.0.7...v1.1.0

Changelog: https://github.com/contourpy/contourpy/releases/tag/v1.1.0
---
 .../python-modules/contourpy/default.nix      | 43 ++++++++-----------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
index dfefc1b4486e..4767917206f5 100644
--- a/pkgs/development/python-modules/contourpy/default.nix
+++ b/pkgs/development/python-modules/contourpy/default.nix
@@ -1,29 +1,21 @@
 { lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-
-# build
-, pybind11
-, setuptools
-
-# propagates
-, numpy
-
-# optionals
 , bokeh
+, buildPythonPackage
 , chromedriver
-, selenium
-
-# tests
+, fetchFromGitHub
 , matplotlib
+, meson-python
+, numpy
 , pillow
+, pybind11
 , pytestCheckHook
+, pythonOlder
+, selenium
 }:
 
 let countourpy = buildPythonPackage rec {
   pname = "contourpy";
-  version = "1.0.7";
+  version = "1.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -32,12 +24,12 @@ let countourpy = buildPythonPackage rec {
     owner = "contourpy";
     repo = "contourpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-n04b9yUoUMH2H7t8um/8h5XaL3hzY/uNMYmOKTVKEPA=";
+    hash = "sha256-7M+5HMDqQI4UgVfW/MXsVyz/yM6wjTcJEdw7vPvzuNY=";
   };
 
   nativeBuildInputs = [
     pybind11
-    setuptools
+    meson-python
   ];
 
   propagatedBuildInputs = [
@@ -45,17 +37,21 @@ let countourpy = buildPythonPackage rec {
   ];
 
   passthru.optional-depdendencies = {
-    bokeh = [ bokeh chromedriver selenium ];
+    bokeh = [
+      bokeh
+      chromedriver
+      selenium
+    ];
   };
 
-  doCheck = false; # infinite recursion with matplotlib, tests in passthru
-
   nativeCheckInputs = [
     matplotlib
     pillow
     pytestCheckHook
   ];
 
+  doCheck = false; # infinite recursion with matplotlib, tests in passthru
+
   passthru.tests = {
     check = countourpy.overridePythonAttrs (_: { doCheck = true; });
   };
@@ -65,11 +61,10 @@ let countourpy = buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/contourpy/contourpy/releases/tag/v${version}";
     description = "Python library for calculating contours in 2D quadrilateral grids";
     homepage = "https://github.com/contourpy/contourpy";
+    changelog = "https://github.com/contourpy/contourpy/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
   };
-};
-in countourpy
+}; in countourpy
