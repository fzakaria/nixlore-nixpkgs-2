From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.mizani: 0.7.4 -> 0.8.1
Date: Wed, 28 Dec 2022 19:32:55 +0000
Message-ID: <208143.patch.780be3d6171f@nixpkgs.nixlore.dev>
In-Reply-To: <208143@nixpkgs.nixlore.dev>
References: <208143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208143/commits/780be3d6171f42beaabc8d286cef067d3804495b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/mizani/compare/v0.7.4...v0.8.1

Changelog: https://github.com/has2k1/mizani/releases/tag/v0.8.1
---
 pkgs/development/python-modules/mizani/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 8fa9aa116039..5777f31bcc41 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -7,12 +7,13 @@
 , pytestCheckHook
 , pythonOlder
 , scipy
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "mizani";
-  version = "0.7.4";
-  format = "setuptools";
+  version = "0.8.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
@@ -20,9 +21,13 @@ buildPythonPackage rec {
     owner = "has2k1";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-oqbo/aQ5L1nQO8BvXH6/8PBPiWcv2m/LUjwow8+J90w=";
+    hash = "sha256-VE0M5/s8/XmmAe8EE/FcHBFGc9ppVWuYOYMuajQeZww=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     matplotlib
     palettable
