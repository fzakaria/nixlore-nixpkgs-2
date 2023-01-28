From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dacite: 1.7.0 -> 1.8.0
Date: Sat, 28 Jan 2023 08:43:19 +0000
Message-ID: <213119.patch.0447aa0a0ca6@nixpkgs.nixlore.dev>
In-Reply-To: <213119@nixpkgs.nixlore.dev>
References: <213119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213119/commits/0447aa0a0ca66afefc200862852e747d73b4d714
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/konradhalas/dacite/compare/refs/tags/v1.7.0...v1.8.0

Changelog: https://github.com/konradhalas/dacite/blob/v1.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/dacite/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index f2e0a4b2d96c..a33a26d5224d 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -2,13 +2,12 @@
 , fetchFromGitHub
 , buildPythonPackage
 , pythonOlder
-, pythonAtLeast
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "dacite";
-  version = "1.7.0";
+  version = "1.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,9 +16,14 @@ buildPythonPackage rec {
     owner = "konradhalas";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-+yWvlJcOmqDkHl3JZfPnIV3C4ieSo4FiBvoUZ0+J4N0=";
+    hash = "sha256-aQwQHFWaXwTaA6GQgDcWT6ivE9YtWtHCTOtxDi503+M=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "--benchmark-autosave --benchmark-json=benchmark.json" ""
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
@@ -28,6 +32,10 @@ buildPythonPackage rec {
     "dacite"
   ];
 
+  disabledTestPaths = [
+    "tests/performance"
+  ];
+
   meta = with lib; {
     description = "Python helper to create data classes from dictionaries";
     homepage = "https://github.com/konradhalas/dacite";
