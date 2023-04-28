From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.userpath: update build system
Date: Fri, 28 Apr 2023 15:01:54 +0000
Message-ID: <228743.patch.0f5695693755@nixpkgs.nixlore.dev>
In-Reply-To: <228743@nixpkgs.nixlore.dev>
References: <228743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228743/commits/0f569569375542e31a3a4e9accdbe603d470eea2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- disable on unsupported Python releases
---
 .../python-modules/userpath/default.nix       | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
index 636409f1d967..46fc9ab92512 100644
--- a/pkgs/development/python-modules/userpath/default.nix
+++ b/pkgs/development/python-modules/userpath/default.nix
@@ -1,29 +1,43 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, hatchling
 , click
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "userpath";
-  version = "1.7.0";
+  version = "1.8.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256="sha256-3NZsX6mxo8EjYvMJu7W8eZK6yK+G0XtOaxpLFmoRxD8=";
+    hash = "sha256-BCM9L8/lz/kRweT7cYl1VkDhUk/4ekuCq51rh1/uV4c=";
   };
 
-  propagatedBuildInputs = [ click ];
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    click
+  ];
 
-  # test suite is difficult to emulate in sandbox due to shell manipulation
+  # Test suite is difficult to emulate in sandbox due to shell manipulation
   doCheck = false;
 
-  pythonImportsCheck = [ "click" "userpath" ];
+  pythonImportsCheck = [
+    "userpath"
+  ];
 
   meta = with lib; {
     description = "Cross-platform tool for adding locations to the user PATH";
     homepage = "https://github.com/ofek/userpath";
-    license = [ licenses.asl20 licenses.mit ];
+    changelog = "https://github.com/ofek/userpath/releases/tag/v${version}";
+    license = with licenses; [ asl20 mit ];
     maintainers = with maintainers; [ yshym ];
   };
 }
