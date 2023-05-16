From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.lazy_import: fix tests
Date: Tue, 16 May 2023 10:04:38 +0000
Message-ID: <232201.patch.0ac6d4a584ff@nixpkgs.nixlore.dev>
In-Reply-To: <232201@nixpkgs.nixlore.dev>
References: <232201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232201/commits/0ac6d4a584ffe94a3c3d40924e75f8df8f317c66
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest --boxed` has been removed from pytest-xdist
---
 .../python-modules/lazy_import/default.nix    | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
index 00766ffc1db4..0329f1de2b49 100644
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ b/pkgs/development/python-modules/lazy_import/default.nix
@@ -1,6 +1,8 @@
 { lib, buildPythonPackage, fetchPypi
-, pytest
-, pytest-xdist
+, pytestCheckHook
+, pytest-forked
+, py
+, python
 , six }:
 
 buildPythonPackage rec {
@@ -13,19 +15,24 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pytest
-    pytest-xdist
+    pytestCheckHook
+    pytest-forked
+    py
   ];
 
   propagatedBuildInputs = [
     six
   ];
 
-  checkPhase = ''
-    cd lazy_import
-    pytest --boxed
+  preCheck = ''
+    # avoid AttributeError: module 'py' has no attribute 'process'
+    export PYTHONPATH=${py}/${python.sitePackages}:$PYTHONPATH
   '';
 
+  pytestFlagsArray = [
+    "--forked"
+  ];
+
   meta = with lib; {
     description = "lazy_import provides a set of functions that load modules, and related attributes, in a lazy fashion.";
     homepage = "https://github.com/mnmelo/lazy_import";
