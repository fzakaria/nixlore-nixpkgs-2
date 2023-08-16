From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.meraki: 1.34.0 -> 1.36.0
Date: Wed, 16 Aug 2023 22:10:05 +0000
Message-ID: <249632.patch.dc0009d9fc7e@nixpkgs.nixlore.dev>
In-Reply-To: <249632@nixpkgs.nixlore.dev>
References: <249632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249632/commits/dc0009d9fc7e8f86e0461539cf6684d3664b4254
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/meraki/dashboard-api-python/releases/tag/1.36.0
---
 pkgs/development/python-modules/meraki/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index ba70066bfff4..2a7db95a730b 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -1,18 +1,21 @@
 { lib
+, aiohttp
 , buildPythonPackage
 , fetchPypi
-, aiohttp
+, pythonOlder
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "meraki";
-  version = "1.34.0";
+  version = "1.36.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rAFoIKHrhHRqcXmvbzlFKFIaHxVLp6CJUhNASwHhpPk=";
+    hash = "sha256-VkXA5eEIEcyPlyI566rwtmIGauxD4ra0Q4ccH4ojc0U=";
   };
 
   propagatedBuildInputs = [
@@ -20,6 +23,9 @@ buildPythonPackage rec {
     requests
   ];
 
+  # All tests require an API key
+  doCheck = false;
+
   pythonImportsCheck = [
     "meraki"
   ];
