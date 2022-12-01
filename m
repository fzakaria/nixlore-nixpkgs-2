From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.pytibber: 0.25.6 -> 0.26.1
Date: Thu, 01 Dec 2022 11:19:19 +0000
Message-ID: <203909.patch.267c1835862c@nixpkgs.nixlore.dev>
In-Reply-To: <203909@nixpkgs.nixlore.dev>
References: <203909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203909/commits/267c1835862c54189c2820fc88e05023f39cf6d6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Danielhiversen/pyTibber/releases/tag/0.26.1
https://github.com/Danielhiversen/pyTibber/releases/tag/0.26.0
---
 pkgs/development/python-modules/pytibber/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index 4583c883904c..f237c2bc4bc3 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , aiohttp
 , async-timeout
-, graphql-subscription-manager
+, gql
 , python-dateutil
 , pytest-asyncio
 , pytestCheckHook
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pytibber";
-  version = "0.25.6";
+  version = "0.26.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -21,15 +21,16 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pyTibber";
     rev = "refs/tags/${version}";
-    hash = "sha256-aGl43gxrnKwo3ZhN+EpSBMZw0wKWf5aIPFx3goo8Nog=";
+    hash = "sha256-Bok5dtEpteo20vnQa0myxFHiu2BViqlvKZ5TxAkfFUM=";
   };
 
   propagatedBuildInputs = [
     aiohttp
     async-timeout
-    graphql-subscription-manager
+    gql
     python-dateutil
-  ];
+  ]
+  ++ gql.optional-dependencies.websockets;
 
   checkInputs = [
     pytest-asyncio
@@ -48,6 +49,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/Danielhiversen/pyTibber/releases/tag/${version}";
     description = "Python library to communicate with Tibber";
     homepage = "https://github.com/Danielhiversen/pyTibber";
     license = licenses.mit;
