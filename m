From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.qcelemental: add pythonImportsCheck
Date: Sat, 09 Jul 2022 20:45:39 +0000
Message-ID: <180890.patch.155a5240c48d@nixpkgs.nixlore.dev>
In-Reply-To: <180890@nixpkgs.nixlore.dev>
References: <180890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180890/commits/155a5240c48db90da93f3fc82693853534f3e5a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcelemental/default.nix    | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
index d40252c563b7..6032a98f7065 100644
--- a/pkgs/development/python-modules/qcelemental/default.nix
+++ b/pkgs/development/python-modules/qcelemental/default.nix
@@ -1,37 +1,47 @@
 { stdenv
-, buildPythonPackage, lib, fetchPypi
+, buildPythonPackage
+, lib
+, fetchPypi
 , networkx
 , numpy
 , pint
 , pydantic
 , pytestCheckHook
-} :
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "qcelemental";
   version = "0.25.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-v1yu6yBEtgVsheku/8YaIaXrsVgMzcFlWAuySPhYgyQ=";
+    hash = "sha256-v1yu6yBEtgVsheku/8YaIaXrsVgMzcFlWAuySPhYgyQ=";
   };
 
   propagatedBuildInputs = [
+    networkx
     numpy
-    pydantic
     pint
-    networkx
+    pydantic
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  doCheck = true;
+  pythonImportsCheck = [
+    "qcelemental"
+  ];
 
   meta = with lib; {
     broken = stdenv.isDarwin;
-    description = "Periodic table, physical constants, and molecule parsing for quantum chemistry";
-    homepage = "http://docs.qcarchive.molssi.org/projects/qcelemental/en/latest/";
+    description = "Periodic table, physical constants and molecule parsing for quantum chemistry";
+    homepage = "http://docs.qcarchive.molssi.org/projects/qcelemental/";
     license = licenses.bsd3;
-    maintainers = [ maintainers.sheepforce ];
+    maintainers = with maintainers; [ sheepforce ];
   };
 }
