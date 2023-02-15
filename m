From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.aiosomecomfort: 0.0.7 -> 0.0.8
Date: Wed, 15 Feb 2023 23:28:45 +0000
Message-ID: <216553.patch.cbf8197c1204@nixpkgs.nixlore.dev>
In-Reply-To: <216553@nixpkgs.nixlore.dev>
References: <216553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216553/commits/cbf8197c12048cc841d417ccb8377a737713e84f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mkmer/AIOSomecomfort/compare/refs/tags/0.0.7...0.0.8

Changelog: https://github.com/mkmer/AIOSomecomfort/releases/tag/0.0.8
---
 .../python-modules/aiosomecomfort/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
index ba1cbf0b7edd..cfb41c7c1fdf 100644
--- a/pkgs/development/python-modules/aiosomecomfort/default.nix
+++ b/pkgs/development/python-modules/aiosomecomfort/default.nix
@@ -3,19 +3,21 @@
 , fetchFromGitHub
 , aiohttp
 , prettytable
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aiosomecomfort";
-  version = "0.0.7";
-
+  version = "0.0.8";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "mkmer";
     repo = "AIOSomecomfort";
     rev = "refs/tags/${version}";
-    hash = "sha256-NVtoQJOC4rNny95/lFk2eJ5mycNSuZrIy1GGZKYZ1VA=";
+    hash = "sha256-SwNHLDizkpOP+zSDzn84J2l8ltZi/ponnptzuVJMHUA=";
   };
 
   propagatedBuildInputs = [
@@ -32,6 +34,7 @@ buildPythonPackage rec {
   meta = {
     description = "AsyicIO client for US models of Honeywell Thermostats";
     homepage = "https://github.com/mkmer/AIOSomecomfort";
+    changelog = "https://github.com/mkmer/AIOSomecomfort/releases/tag/${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
