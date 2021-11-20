From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] python3Packages.nessclient: enable tests
Date: Sat, 20 Nov 2021 23:32:51 +0000
Message-ID: <146820.patch.6050b5eeaa8f@nixpkgs.nixlore.dev>
In-Reply-To: <146820@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820/commits/6050b5eeaa8fc261bd0504acd3b95c8d7c5847ef
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nessclient/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nessclient/default.nix b/pkgs/development/python-modules/nessclient/default.nix
index c21ef192bec9..d91a80eb9d0f 100644
--- a/pkgs/development/python-modules/nessclient/default.nix
+++ b/pkgs/development/python-modules/nessclient/default.nix
@@ -1,9 +1,12 @@
 { lib
+, asynctest
 , buildPythonPackage
 , click
 , fetchFromGitHub
 , justbackoff
 , pythonOlder
+, pytest-asyncio
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -25,15 +28,18 @@ buildPythonPackage rec {
     click
   ];
 
-  # Tests are not shipped
-  doCheck = false;
+  checkInputs = [
+    asynctest
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "nessclient"
   ];
 
   meta = with lib; {
-    description = "Python implementation/abstraction of the Ness D8x / D16x Serial Interface ASCII protocol";
+    description = "Python implementation/abstraction of the Ness D8x/D16x Serial Interface ASCII protocol";
     homepage = "https://github.com/nickw444/nessclient";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
