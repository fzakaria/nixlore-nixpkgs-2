From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.axis: 46 -> 47
Date: Tue, 21 Feb 2023 08:02:27 +0000
Message-ID: <217465.patch.0f2d17280217@nixpkgs.nixlore.dev>
In-Reply-To: <217465@nixpkgs.nixlore.dev>
References: <217465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217465/commits/0f2d172802172dad72e30c32b2373d6757b5e2b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kane610/axis/compare/refs/tags/v46...v47

Changelog: https://github.com/Kane610/axis/releases/tag/v47
---
 pkgs/development/python-modules/axis/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index e09a1fa7d4bc..2ac4a7be1d3f 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -6,19 +6,22 @@
 , httpx
 , orjson
 , packaging
+, pythonOlder
 , xmltodict
 }:
 
 buildPythonPackage rec {
   pname = "axis";
-  version = "46";
+  version = "47";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "Kane610";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-alhezwRPag+6JoC4zbusWdxFyZQ2dZl04Uj1PkiN4qo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-a8YvFX3IcbX4Sm75GzGv7vIyMmSHxwGejyq6nE7foOE=";
   };
 
   propagatedBuildInputs = [
@@ -32,7 +35,10 @@ buildPythonPackage rec {
 
   # Tests requires a server on localhost
   doCheck = false;
-  pythonImportsCheck = [ "axis" ];
+
+  pythonImportsCheck = [
+    "axis"
+  ];
 
   meta = with lib; {
     description = "Python library for communicating with devices from Axis Communications";
