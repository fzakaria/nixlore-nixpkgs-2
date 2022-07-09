From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.qcengine: add pythonImportsCheck
Date: Sat, 09 Jul 2022 20:45:40 +0000
Message-ID: <180890.patch.205341353556@nixpkgs.nixlore.dev>
In-Reply-To: <180890@nixpkgs.nixlore.dev>
References: <180890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180890/commits/205341353556b628920c9141e60ca4ec1c327b19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcengine/default.nix       | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
index 0a2c32ca9110..2290bfbc3247 100644
--- a/pkgs/development/python-modules/qcengine/default.nix
+++ b/pkgs/development/python-modules/qcengine/default.nix
@@ -1,19 +1,26 @@
-{ buildPythonPackage
-, lib
+{ lib
+, buildPythonPackage
 , fetchPypi
 , psutil
 , py-cpuinfo
 , pydantic
+, pytestCheckHook
+, pythonOlder
 , pyyaml
 , qcelemental
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "qcengine";
   version = "0.24.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
-  checkInputs = [ pytestCheckHook ];
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-T6/gC3HHCnI3O1Gkj/MdistL93bwymtEfNF6PmA7TN0=";
+  };
 
   propagatedBuildInputs = [
     psutil
@@ -23,18 +30,18 @@ buildPythonPackage rec {
     qcelemental
   ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-T6/gC3HHCnI3O1Gkj/MdistL93bwymtEfNF6PmA7TN0=";
-  };
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  doCheck = true;
+  pythonImportsCheck = [
+    "qcengine"
+  ];
 
   meta = with lib; {
     description = "Quantum chemistry program executor and IO standardizer (QCSchema) for quantum chemistry";
-    homepage = "http://docs.qcarchive.molssi.org/projects/qcelemental/en/latest/";
+    homepage = "http://docs.qcarchive.molssi.org/projects/qcelemental/";
     license = licenses.bsd3;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ maintainers.sheepforce ];
+    maintainers = with maintainers; [ sheepforce ];
   };
 }
