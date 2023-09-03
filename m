From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.sklearn-deap: refactor
Date: Sun, 03 Sep 2023 03:51:08 +0000
Message-ID: <253042.patch.4a65ac398b82@nixpkgs.nixlore.dev>
In-Reply-To: <253042@nixpkgs.nixlore.dev>
References: <253042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253042/commits/4a65ac398b822a8e3572d2764a0b5f47ccc0c27b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- add unittestCheckHook to nativeCheckInputs
- enable pythonImportsCheck
- change the license to MIT from LGPL3
---
 .../python-modules/sklearn-deap/default.nix   | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sklearn-deap/default.nix b/pkgs/development/python-modules/sklearn-deap/default.nix
index 65c3b7685bb97..7e8f8e159ecad 100644
--- a/pkgs/development/python-modules/sklearn-deap/default.nix
+++ b/pkgs/development/python-modules/sklearn-deap/default.nix
@@ -1,13 +1,23 @@
-{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch, numpy, scipy, deap, scikit-learn, python }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, deap
+, numpy
+, scikit-learn
+, scipy
+, unittestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "sklearn-deap";
   version = "0.3.0";
+  format = "setuptools";
 
   # No tests in Pypi
   src = fetchFromGitHub {
     owner = "rsteca";
-    repo = pname;
+    repo = "sklearn-deap";
     rev = version;
     hash = "sha256-bXBHlv1pIOyDLKCBeffyHaTZ7gNiZNl0soa73e8E4/M=";
   };
@@ -26,14 +36,16 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy scipy deap scikit-learn ];
 
-  checkPhase = ''
-    ${python.interpreter} test.py
-  '';
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "evolutionary_search" ];
 
   meta = with lib; {
     description = "Use evolutionary algorithms instead of gridsearch in scikit-learn";
     homepage = "https://github.com/rsteca/sklearn-deap";
-    license = licenses.lgpl3;
+    license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
   };
 }
