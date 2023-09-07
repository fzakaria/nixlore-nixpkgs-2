From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] python311Packages.aemet-opendata: 0.2.2 -> 0.4.4 (#251325)
Date: Thu, 07 Sep 2023 10:32:56 +0000
Message-ID: <253832.patch.a26de1475363@nixpkgs.nixlore.dev>
In-Reply-To: <253832@nixpkgs.nixlore.dev>
References: <253832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253832/commits/a26de14753637e131685fd1913096113bd20d72f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python311Packages.aemet-opendata: add changelog to meta

* python311Packages.aemet-opendata: 0.2.2 -> 0.3.0

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.2.2...0.3.0

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.3.0

* python311Packages.aemet-opendata: 0.3.0 -> 0.4.3

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.3.0...0.4.3

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.4.3

* python311Packages.aemet-opendata: 0.4.3 -> 0.4.4

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.4.3...0.4.4

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.4.4
---
 .../python-modules/aemet-opendata/default.nix | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 64e3cfa7b032..90f28265c090 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -1,26 +1,36 @@
 { lib
+, aiohttp
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , geopy
+, pythonOlder
 , requests
+, setuptools
 , urllib3
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.2.2";
+  version = "0.4.4";
+  format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     rev = "refs/tags/${version}";
-    hash = "sha256-3f3hvui00oItu6t9rKecoCquqsD1Eeqz+SEsLBqGt48=";
+    hash = "sha256-Jm7fv1fNavp2GkfKPhZXYGnGuCBy6BdN9iTNYTBIyew=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   propagatedBuildInputs = [
+    aiohttp
     geopy
     requests
     urllib3
@@ -29,11 +39,14 @@ buildPythonPackage rec {
   # no tests implemented
   doCheck = false;
 
-  pythonImportsCheck = [ "aemet_opendata.interface" ];
+  pythonImportsCheck = [
+    "aemet_opendata.interface"
+  ];
 
   meta = with lib; {
     description = "Python client for AEMET OpenData Rest API";
     homepage = "https://github.com/Noltari/AEMET-OpenData";
+    changelog = "https://github.com/Noltari/AEMET-OpenData/releases/tag/${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ dotlambda ];
   };
