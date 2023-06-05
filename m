From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.wallbox: add changelog to meta
Date: Mon, 05 Jun 2023 07:21:57 +0000
Message-ID: <236042.patch.5567510f9e54@nixpkgs.nixlore.dev>
In-Reply-To: <236042@nixpkgs.nixlore.dev>
References: <236042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236042/commits/5567510f9e54f33125d3ccad021a63739e318532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- update sorting
---
 pkgs/development/python-modules/wallbox/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wallbox/default.nix b/pkgs/development/python-modules/wallbox/default.nix
index 790762daef9f..4fe26418ef83 100644
--- a/pkgs/development/python-modules/wallbox/default.nix
+++ b/pkgs/development/python-modules/wallbox/default.nix
@@ -1,8 +1,8 @@
 { lib
+, aenum
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
-, aenum
+, pythonOlder
 , requests
 , simplejson
 }:
@@ -10,6 +10,7 @@
 buildPythonPackage rec {
   pname = "wallbox";
   version = "0.4.14";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -27,11 +28,14 @@ buildPythonPackage rec {
   # no tests implemented
   doCheck = false;
 
-  pythonImportsCheck = [ "wallbox" ];
+  pythonImportsCheck = [
+    "wallbox"
+  ];
 
   meta = with lib; {
     description = "Module for interacting with Wallbox EV charger api";
     homepage = "https://github.com/cliviu74/wallbox";
+    changelog = "https://github.com/cliviu74/wallbox/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
