From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.variants: remove pytest-runner
Date: Sat, 10 Jun 2023 12:45:08 +0000
Message-ID: <237032.patch.d8c763483060@nixpkgs.nixlore.dev>
In-Reply-To: <237032@nixpkgs.nixlore.dev>
References: <237032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237032/commits/d8c763483060a71d3cdc3b6bda1e93d80e424111
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- add pythonImportsCheck
- disable on unsupported Python releases
- add format
---
 .../python-modules/variants/default.nix       | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/variants/default.nix b/pkgs/development/python-modules/variants/default.nix
index e1483dbf96fd..8379034af9e5 100644
--- a/pkgs/development/python-modules/variants/default.nix
+++ b/pkgs/development/python-modules/variants/default.nix
@@ -1,20 +1,22 @@
-{ buildPythonPackage
-, isPy27
+{ lib
+, buildPythonPackage
 , fetchPypi
-, pytest-runner
-, setuptools-scm
 , pytestCheckHook
+, pythonOlder
+, setuptools-scm
 , six
-, lib
 }:
 
 buildPythonPackage rec {
   pname = "variants";
   version = "0.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version ;
-    sha256 = "511f75b4cf7483c27e4d86d9accf2b5317267900c166d17636beeed118929b90";
+    inherit pname version;
+    hash = "sha256-UR91tM90g8J+TYbZrM8rUxcmeQDBZtF2Nr7u0RiSm5A=";
   };
 
   nativeBuildInputs = [
@@ -26,9 +28,14 @@ buildPythonPackage rec {
     six
   ];
 
+  pythonImportsCheck = [
+    "variants"
+  ];
+
   meta = with lib; {
     description = "Library providing syntactic sugar for creating variant forms of a canonical function";
     homepage = "https://github.com/python-variants/variants";
+    changelog = "https://github.com/python-variants/variants/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ rakesh4g ];
   };
