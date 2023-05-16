From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.trackpy: add missing input looseversion
Date: Tue, 16 May 2023 20:23:24 +0000
Message-ID: <232295.patch.87f208b505f6@nixpkgs.nixlore.dev>
In-Reply-To: <232295@nixpkgs.nixlore.dev>
References: <232295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232295/commits/87f208b505f6aeb8aaa78aa31c5a2b560c1c4dab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- add format
- disable on unsupported Python releases
---
 .../python-modules/trackpy/default.nix        | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
index c29d30962782..29815423372c 100644
--- a/pkgs/development/python-modules/trackpy/default.nix
+++ b/pkgs/development/python-modules/trackpy/default.nix
@@ -2,19 +2,23 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, numpy
-, scipy
-, six
-, pandas
-, pyyaml
+, looseversion
 , matplotlib
 , numba
+, numpy
+, pandas
 , pytestCheckHook
+, pythonOlder
+, pyyaml
+, scipy
 }:
 
 buildPythonPackage rec {
   pname = "trackpy";
   version = "0.6.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "soft-matter";
@@ -24,13 +28,13 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    looseversion
+    matplotlib
+    numba
     numpy
-    scipy
-    six
     pandas
     pyyaml
-    matplotlib
-    numba
+    scipy
   ];
 
   nativeCheckInputs = [
@@ -44,11 +48,16 @@ buildPythonPackage rec {
     echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
   '';
 
+  pythonImportsCheck = [
+    "trackpy"
+  ];
+
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
     description = "Particle-tracking toolkit";
     homepage = "https://github.com/soft-matter/trackpy";
+    changelog = "https://github.com/soft-matter/trackpy/releases/tag/v${version}";
     license = licenses.bsd3;
-    maintainers = [ maintainers.costrouc ];
+    maintainers = with maintainers; [ costrouc ];
+    broken = (stdenv.isLinux && stdenv.isAarch64);
   };
 }
