From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] python3Packages.samsungtvws: propagate async extra dependencies
Date: Wed, 06 Apr 2022 17:14:54 +0000
Message-ID: <167560.patch.6518b77721a4@nixpkgs.nixlore.dev>
In-Reply-To: <167560@nixpkgs.nixlore.dev>
References: <167560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167560/commits/6518b77721a4362fddda3e249603aab42dc31cb3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-assistant dependency generation does not yet handle extra
requires, so we need to propagate those unconditionally right now.
---
 pkgs/development/python-modules/samsungtvws/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index cd137b1547ea..05dc36947650 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -1,6 +1,8 @@
 { lib, buildPythonPackage, fetchPypi, isPy27
+, aiohttp
 , requests
 , websocket-client
+, websockets
 }:
 
 buildPythonPackage rec {
@@ -14,8 +16,10 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    websocket-client
+    aiohttp
     requests
+    websocket-client
+    websockets
   ];
 
   # no tests
