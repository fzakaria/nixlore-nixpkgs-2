From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dbf: disable on older Python releases
Date: Tue, 10 May 2022 06:16:56 +0000
Message-ID: <172288.patch.97ed4e85eab6@nixpkgs.nixlore.dev>
In-Reply-To: <172288@nixpkgs.nixlore.dev>
References: <172288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172288/commits/97ed4e85eab62532cb8fc3bc6e2cdc446b2f8bbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- run tests
---
 .../python-modules/dbf/default.nix            | 51 +++++++++++--------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index 1bf922012d39..6c85d0def6e8 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -1,28 +1,39 @@
-{ lib, fetchPypi, buildPythonPackage, aenum, isPy3k, pythonOlder, enum34, python }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, aenum
+, pythonOlder
+, python
+}:
 
 buildPythonPackage rec {
-    pname = "dbf";
-    version = "0.99.2";
+  pname = "dbf";
+  version = "0.99.2";
+  format = "setuptools";
 
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "sha256-aeutAP2y+bUmUOZ39TpXULP+egeBcjyDmtoCheGzw+0=";
-    };
+  disabled = pythonOlder "3.7";
 
-    propagatedBuildInputs = [ aenum ] ++ lib.optional (pythonOlder "3.4") enum34;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aeutAP2y+bUmUOZ39TpXULP+egeBcjyDmtoCheGzw+0=";
+  };
 
-    doCheck = !isPy3k;
-    # tests are not yet ported.
-    # https://groups.google.com/forum/#!topic/python-dbase/96rx2xmCG4w
+  propagatedBuildInputs = [
+    aenum
+  ];
 
-    checkPhase = ''
-      ${python.interpreter} dbf/test.py
-    '';
+  checkPhase = ''
+    ${python.interpreter} dbf/test.py
+  '';
 
-    meta = with lib; {
-      description = "Pure python package for reading/writing dBase, FoxPro, and Visual FoxPro .dbf files";
-      homepage    = "https://pypi.python.org/pypi/dbf";
-      license     = licenses.bsd2;
-      maintainers = with maintainers; [ vrthra ];
-    };
+  pythonImportsCheck = [
+    "dbf"
+  ];
+
+  meta = with lib; {
+    description = "Module for reading/writing dBase, FoxPro, and Visual FoxPro .dbf files";
+    homepage = "https://github.com/ethanfurman/dbf";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ vrthra ];
+  };
 }
