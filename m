From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] python3Packages.zigpy: 0.50.3 -> 0.51.2
Date: Wed, 05 Oct 2022 20:22:24 +0000
Message-ID: <194640.patch.93babf43bf4f@nixpkgs.nixlore.dev>
In-Reply-To: <194640@nixpkgs.nixlore.dev>
References: <194640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194640/commits/93babf43bf4f72485459ee948138095ce0de29a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zigpy/releases/tag/0.51.2
https://github.com/zigpy/zigpy/releases/tag/0.51.1
https://github.com/zigpy/zigpy/releases/tag/0.51.0
---
 pkgs/development/python-modules/zigpy/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 242c9ff95b1e..e8d846273c35 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -9,7 +9,7 @@
 , fetchFromGitHub
 , pycryptodome
 , pyserial-asyncio
-, pytest-aiohttp
+, pytest-asyncio
 , pytest-timeout
 , pytestCheckHook
 , pythonOlder
@@ -41,12 +41,11 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    asynctest
     freezegun
-    pytest-aiohttp
+    pytest-asyncio
     pytest-timeout
     pytestCheckHook
-  ]  ++ lib.optionals (pythonOlder "3.8") [
-    asynctest
   ];
 
   pythonImportsCheck = [
