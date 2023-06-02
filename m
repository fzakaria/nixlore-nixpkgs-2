From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.python-daemon: 2.3.0 -> 3.0.1
Date: Fri, 02 Jun 2023 23:03:31 +0000
Message-ID: <235669.patch.4acd9c04d645@nixpkgs.nixlore.dev>
In-Reply-To: <235669@nixpkgs.nixlore.dev>
References: <235669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235669/commits/4acd9c04d645076eda9bae71b16e84a9f10dea5a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pagure.io/python-daemon/blob/067759fb4c802275d6d3b7dc34115ffb69bb79d5/f/ChangeLog
---
 .../python-modules/python-daemon/default.nix  | 38 ++++++++-----------
 1 file changed, 16 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/python-daemon/default.nix b/pkgs/development/python-modules/python-daemon/default.nix
index 6b49888143ec..723fdac68e26 100644
--- a/pkgs/development/python-modules/python-daemon/default.nix
+++ b/pkgs/development/python-modules/python-daemon/default.nix
@@ -1,36 +1,43 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+
+# build-system
 , docutils
+, packaging
+, setuptools
+
+# dependencies
 , lockfile
+
+# tests
 , pytestCheckHook
+, pythonOlder
 , testscenarios
 , testtools
-, twine
-, python
-, pythonOlder
-, fetchpatch
 }:
 
 buildPythonPackage rec {
   pname = "python-daemon";
-  version = "2.3.0";
-  format = "setuptools";
+  version = "3.0.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bda993f1623b1197699716d68d983bb580043cf2b8a66a01274d9b8297b0aeaf";
+    hash = "sha256-bFdFI3L36v9Ak0ocA60YJr9eeTVY6H/vSRMeZGS02uU=";
   };
 
   nativeBuildInputs = [
-    twine
+    setuptools
+    packaging
+    docutils
   ];
 
   propagatedBuildInputs = [
-    docutils
     lockfile
+    setuptools
   ];
 
   nativeCheckInputs = [
@@ -39,18 +46,6 @@ buildPythonPackage rec {
     testtools
   ];
 
-  patches = [
-    # Should be fixed in the next release
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/python-daemon/raw/rawhide/f/python-daemon-safe_hasattr.patch";
-      hash = "sha256-p5epAlM/sdel01oZkSI1vahUZYX8r90WCJuvBnfMaus=";
-    })
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/python-daemon/raw/rawhide/f/tests-remove-duplicate-mocking.patch";
-      hash = "sha256-5b/dFR3Z8xaPw8AZU95apDZd4ZfmMQhAmavWkVaJog8=";
-    })
-  ];
-
   disabledTestPaths = [
     # requires removed distutils.command
     "test_version.py"
@@ -77,7 +72,6 @@ buildPythonPackage rec {
     "daemon"
     "daemon.daemon"
     "daemon.pidfile"
-    "daemon.runner"
   ];
 
   meta = with lib; {
