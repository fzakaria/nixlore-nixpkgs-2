From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python3Packages.accuweather: 0.0.11 -> 0.1.0
Date: Wed, 03 Mar 2021 21:21:41 +0000
Message-ID: <115016.patch.c7b6d1a466a9@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016/commits/c7b6d1a466a93f4d63b5bc73866af58d9d878524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/accuweather/default.nix    | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
index ed6dcb54377e..da2feef18c83 100644
--- a/pkgs/development/python-modules/accuweather/default.nix
+++ b/pkgs/development/python-modules/accuweather/default.nix
@@ -1,22 +1,43 @@
-{ aiohttp, buildPythonPackage, fetchFromGitHub, lib, pytest, pytestCheckHook
-, pytestcov, pytestrunner, pytest-asyncio, python, pythonOlder }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestrunner
+, aiohttp
+, aioresponses
+, pytestCheckHook
+, pytestcov
+, pytest-asyncio
+}:
 
 buildPythonPackage rec {
   pname = "accuweather";
-  version = "0.0.11";
+  version = "0.1.0";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = pname;
     rev = version;
-    sha256 = "1sgbw9yldf81phwx6pbvqg9sp767whxymyj0ca9pwx1r6ipr080h";
+    sha256 = "0jp2x7fgg1shgr1fx296rni00lmjjmjgg141giljzizgd04dwgy3";
   };
 
+  postPatch = ''
+    # we don't have pytest-error-for-skips packaged
+    substituteInPlace pytest.ini --replace "--error-for-skips" ""
+  '';
+
   nativeBuildInputs = [ pytestrunner ];
+
   propagatedBuildInputs = [ aiohttp ];
-  checkInputs = [ pytestCheckHook pytestcov pytest-asyncio ];
+
+  checkInputs = [
+    aioresponses
+    pytestCheckHook
+    pytestcov
+    pytest-asyncio
+  ];
 
   meta = with lib; {
     description =
