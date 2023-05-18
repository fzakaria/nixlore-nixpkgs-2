From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.plum-py: add changelog to meta
Date: Thu, 18 May 2023 20:14:08 +0000
Message-ID: <232703.patch.1ca636d15e73@nixpkgs.nixlore.dev>
In-Reply-To: <232703@nixpkgs.nixlore.dev>
References: <232703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232703/commits/1ca636d15e73fca28445ebaf23b26672460568d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/plum-py/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index 180449ef883e..b0cd4c4aea5b 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -1,20 +1,22 @@
 { lib
+, baseline
 , buildPythonPackage
 , fetchFromGitLab
-, isPy3k
 , pytestCheckHook
-, baseline
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "plum-py";
   version = "0.8.6";
-  disabled = !isPy3k;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-gZSRqijKdjqOZe1+4aeycpCPsh6HC5sRbyVjgK+g4wM=";
   };
 
@@ -23,20 +25,23 @@ buildPythonPackage rec {
     sed -i "/python_requires =/d" setup.cfg
   '';
 
-  pythonImportsCheck = [ "plum" ];
-
   nativeCheckInputs = [
     baseline
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "plum"
+  ];
+
   pytestFlagsArray = [
     "tests"
   ];
 
   meta = with lib; {
     description = "Classes and utilities for packing/unpacking bytes";
-    homepage = "https://plum-py.readthedocs.io/en/latest/index.html";
+    homepage = "https://plum-py.readthedocs.io/";
+    changelog = "https://gitlab.com/dangass/plum/-/blob/${version}/docs/release_notes.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ dnr ];
   };
