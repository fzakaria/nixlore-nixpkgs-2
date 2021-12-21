From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.beartype: add format
Date: Tue, 21 Dec 2021 17:32:16 +0000
Message-ID: <151605.patch.28fd284959f8@nixpkgs.nixlore.dev>
In-Reply-To: <151605@nixpkgs.nixlore.dev>
References: <151605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151605/commits/28fd284959f8c5dd03cc0a25ce7e00b70c672381
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/beartype/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index 57b309b80056..d77a4db3e331 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -1,14 +1,16 @@
 { lib
-, pythonOlder
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
+, pythonOlder
 }:
 
 
 buildPythonPackage rec {
   pname = "beartype";
   version = "0.9.1";
+  format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
@@ -16,8 +18,13 @@ buildPythonPackage rec {
     sha256 = "YjYw3CQ7DaWoTw+kFOaqryYT5WetGav+aoHBfqWrYvE=";
   };
 
-  checkInputs = [ pytestCheckHook ];
-  pythonImportsCheck = [ "beartype" ];
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "beartype"
+  ];
 
   meta = with lib; {
     description = "Fast runtime type checking for Python";
