From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] python3Packages.axis: 44 -> 46
Date: Wed, 01 Feb 2023 23:23:22 +0000
Message-ID: <214070.patch.c0156b1cc807@nixpkgs.nixlore.dev>
In-Reply-To: <214070@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070/commits/c0156b1cc8075a6e0361848d5f04b9867bc44e57
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kane610/axis/releases/tag/v45
https://github.com/Kane610/axis/releases/tag/v46
---
 pkgs/development/python-modules/axis/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index b926a1abc25b..e09a1fa7d4bc 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -1,26 +1,31 @@
 { lib
+, async-timeout
 , attrs
 , buildPythonPackage
 , fetchFromGitHub
 , httpx
+, orjson
 , packaging
 , xmltodict
 }:
 
 buildPythonPackage rec {
   pname = "axis";
-  version = "44";
+  version = "46";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Kane610";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-GC8GiDP/QHU+8swe60VFPRx8kSMMHuXjIPEKCja8HPE=";
+    hash = "sha256-alhezwRPag+6JoC4zbusWdxFyZQ2dZl04Uj1PkiN4qo=";
   };
 
   propagatedBuildInputs = [
+    async-timeout
     attrs
     httpx
+    orjson
     packaging
     xmltodict
   ];
@@ -32,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for communicating with devices from Axis Communications";
     homepage = "https://github.com/Kane610/axis";
+    changelog = "https://github.com/Kane610/axis/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
