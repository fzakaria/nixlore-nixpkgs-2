From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.blinkpy: 0.19.2 -> 0.20.0
Date: Mon, 30 Jan 2023 11:00:18 +0000
Message-ID: <213553.patch.8aad48d79e65@nixpkgs.nixlore.dev>
In-Reply-To: <213553@nixpkgs.nixlore.dev>
References: <213553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213553/commits/8aad48d79e65b445e0a9e9849f18844b7bf94f69
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fronzbot/blinkpy/compare/refs/tags/v0.19.2...v0.20.0

Changelog: https://github.com/fronzbot/blinkpy/releases/tag/v0.20.0
---
 pkgs/development/python-modules/blinkpy/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
index 1127577dbf67..8b28cfacf1ac 100644
--- a/pkgs/development/python-modules/blinkpy/default.nix
+++ b/pkgs/development/python-modules/blinkpy/default.nix
@@ -1,32 +1,34 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pytestCheckHook
 , python-dateutil
 , python-slugify
-, requests
-, pytestCheckHook
 , pythonAtLeast
 , pythonOlder
+, requests
+, sortedcontainers
 }:
 
 buildPythonPackage rec {
   pname = "blinkpy";
-  version = "0.19.2";
+  version = "0.20.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "fronzbot";
     repo = "blinkpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-depaXtbXo5F1JC3M24i6ynWhpm9x9O7UCjkoSzFaSZI=";
+    hash = "sha256-6la8rCmMtH2N4/P5OVGht1wgSuiW16MmF5a422LADV4=";
   };
 
   propagatedBuildInputs = [
     python-dateutil
     python-slugify
     requests
+    sortedcontainers
   ];
 
   nativeCheckInputs = [
