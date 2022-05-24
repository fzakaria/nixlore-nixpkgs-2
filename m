From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pip-tools: update disable
Date: Tue, 24 May 2022 06:42:40 +0000
Message-ID: <174241.patch.6d3a164c742e@nixpkgs.nixlore.dev>
In-Reply-To: <174241@nixpkgs.nixlore.dev>
References: <174241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174241/commits/6d3a164c742ed0f333fcbed512733343a708ee58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update inputs
- add pythonImportsCheck
---
 .../python-modules/pip-tools/default.nix      | 47 +++++++++++--------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index ab48eb3e37b6..41e4edbb6ba9 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -1,37 +1,30 @@
 { lib
-, fetchPypi
-, pythonOlder
+, stdenv
 , buildPythonPackage
+, click
+, fetchPypi
+, pep517
 , pip
-, pytestCheckHook
 , pytest-xdist
-, click
+, pytestCheckHook
+, pythonOlder
+, setuptools
 , setuptools-scm
-, pep517
-, stdenv
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "pip-tools";
   version = "6.6.2";
+  format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-9jhQOp932Y2afXJYSxUI0/gu0Bm4+rJPTlrQeMG4yV4=";
+    hash = "sha256-9jhQOp932Y2afXJYSxUI0/gu0Bm4+rJPTlrQeMG4yV4=";
   };
 
-  checkInputs = [
-    pytestCheckHook
-    pytest-xdist
-  ];
-
-  preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
-    # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
-    export no_proxy='*';
-  '';
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -40,14 +33,30 @@ buildPythonPackage rec {
     click
     pep517
     pip
+    setuptools
+    wheel
   ];
 
+  checkInputs = [
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+    # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
+    export no_proxy='*';
+  '';
+
   disabledTests = [
-    # these want internet access
+    # Tests require network access
     "network"
     "test_direct_reference_with_extras"
   ];
 
+  pythonImportsCheck = [
+    "piptools"
+  ];
+
   meta = with lib; {
     description = "Keeps your pinned dependencies fresh";
     homepage = "https://github.com/jazzband/pip-tools/";
