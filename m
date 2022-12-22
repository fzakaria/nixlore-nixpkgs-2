From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.python-crontab: disabled on older Python releases
Date: Thu, 22 Dec 2022 17:37:47 +0000
Message-ID: <207299.patch.5f1760cb902c@nixpkgs.nixlore.dev>
In-Reply-To: <207299@nixpkgs.nixlore.dev>
References: <207299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207299/commits/5f1760cb902c3b964fdfeeaf7be5bd3e42dfa8df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/python-crontab/default.nix | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
index 325dcb3f4fa9..644d00fb337c 100644
--- a/pkgs/development/python-modules/python-crontab/default.nix
+++ b/pkgs/development/python-modules/python-crontab/default.nix
@@ -1,22 +1,40 @@
-{ lib, buildPythonPackage, fetchPypi, python-dateutil, pytestCheckHook }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python-dateutil
+, pytestCheckHook
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "python-crontab";
   version = "2.7.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-shr0ZHx7u4SP7y8CBhbGsCidy5+UtPmRpVMQ/5vsV0k=";
+    hash = "sha256-shr0ZHx7u4SP7y8CBhbGsCidy5+UtPmRpVMQ/5vsV0k=";
   };
 
-  checkInputs = [ pytestCheckHook ];
+  propagatedBuildInputs = [
+    python-dateutil
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   disabledTests = [
     "test_07_non_posix_shell"
     # doctest that assumes /tmp is writeable, awkward to patch
     "test_03_usage"
   ];
 
-  propagatedBuildInputs = [ python-dateutil ];
+  pythonImportsCheck = [
+    "crontab"
+  ];
 
   meta = with lib; {
     description = "Python API for crontab";
@@ -24,7 +42,7 @@ buildPythonPackage rec {
       Crontab module for reading and writing crontab files
       and accessing the system cron automatically and simply using a direct API.
     '';
-    homepage = "https://pypi.org/project/python-crontab/";
+    homepage = "https://gitlab.com/doctormo/python-crontab/";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ kfollesdal ];
   };
