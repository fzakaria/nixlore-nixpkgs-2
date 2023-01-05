From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.pylint: 2.15.5 -> 2.15.9
Date: Thu, 05 Jan 2023 15:15:55 +0000
Message-ID: <209180.patch.5f65eb06cc64@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/5f65eb06cc642e90cdc942dc6a22fbaa31a855d0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyCQA/pylint/releases/tag/v2.15.6
https://github.com/PyCQA/pylint/releases/tag/v2.15.7
https://github.com/PyCQA/pylint/releases/tag/v2.15.8
https://github.com/PyCQA/pylint/releases/tag/v2.15.9
---
 pkgs/development/python-modules/pylint/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index a8a0229f8621..60204d70ca64 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -16,6 +16,7 @@
 , tomlkit
 , typing-extensions
 , gitpython
+, py
 , pytest-timeout
 , pytest-xdist
 , pytestCheckHook
@@ -23,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "pylint";
-  version = "2.15.5";
+  version = "2.15.9";
   format = "pyproject";
 
   disabled = pythonOlder "3.7.2";
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-dchzwMaUhHB1TqcaMZO9tCZ4KA5I1T+tdkGOxikm5AY=";
+    hash = "sha256-T+om5rrG0Gjyr05L5X4j82/S11Q7JBUDNOm4gVEQ494=";
   };
 
   patches = [
@@ -75,6 +76,7 @@ buildPythonPackage rec {
   checkInputs = [
     gitpython
     # https://github.com/PyCQA/pylint/blob/main/requirements_test_min.txt
+    py
     pytest-timeout
     pytest-xdist
     pytestCheckHook
