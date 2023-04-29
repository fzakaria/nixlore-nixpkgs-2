From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.edalize: disable on unsupported Python releases
Date: Sat, 29 Apr 2023 18:01:07 +0000
Message-ID: <228959.patch.922975063092@nixpkgs.nixlore.dev>
In-Reply-To: <228959@nixpkgs.nixlore.dev>
References: <228959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228959/commits/922975063092ec3bb559909c4d580ee5609110ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/edalize/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index cbd93919b4c7..f3c1376336ce 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -5,6 +5,7 @@
 , jinja2
 , pandas
 , pytestCheckHook
+, pythonOlder
 , which
 , yosys
 }:
@@ -12,6 +13,9 @@
 buildPythonPackage rec {
   pname = "edalize";
   version = "0.4.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "olofk";
@@ -26,7 +30,9 @@ buildPythonPackage rec {
     patchShebangs tests/mock_commands/vsim
   '';
 
-  propagatedBuildInputs = [ jinja2 ];
+  propagatedBuildInputs = [
+    jinja2
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -35,7 +41,9 @@ buildPythonPackage rec {
     yosys
   ];
 
-  pythonImportsCheck = [ "edalize" ];
+  pythonImportsCheck = [
+    "edalize"
+  ];
 
   disabledTestPaths = [
     "tests/test_questa_formal.py"
