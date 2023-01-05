From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.cucumber-tag-expressions: Fix tests
Date: Thu, 05 Jan 2023 15:16:07 +0000
Message-ID: <209180.patch.9f4bff5a35f5@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/9f4bff5a35f5592cb601766c03bfe8a4fedeaa0d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cucumber-tag-expressions/default.nix        | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index f286cd4a7f02..b2494e9c17f5 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -1,4 +1,10 @@
-{ lib, fetchPypi, buildPythonPackage, pytest, pytest-html }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, py
+, pytestCheckHook
+, pytest-html
+ }:
 
 buildPythonPackage rec {
   pname = "cucumber-tag-expressions";
@@ -9,11 +15,14 @@ buildPythonPackage rec {
     sha256 = "e314d5fed6eebb2f90380271f562248fb15e18636764faf40f4dde4b28b1f960";
   };
 
-  checkInputs = [ pytest pytest-html ];
-  checkPhase = "pytest tests/*/*.py";
+  checkInputs = [
+    py
+    pytestCheckHook
+    pytest-html
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/cucumber/tag-expressions-python";
+    homepage = "https://github.com/cucumber/tag-expressions";
     description = "Provides tag-expression parser for cucumber/behave";
     license = licenses.mit;
     maintainers = with maintainers; [ maxxk ];
