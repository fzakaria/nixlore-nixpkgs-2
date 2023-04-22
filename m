From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.fints: 3.1.0 -> 4.0.0
Date: Sat, 22 Apr 2023 23:03:34 +0000
Message-ID: <227701.patch.b5fdede23cc9@nixpkgs.nixlore.dev>
In-Reply-To: <227701@nixpkgs.nixlore.dev>
References: <227701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227701/commits/b5fdede23cc979262897eda8000312294c15e07e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/raphaelm/python-fints/compare/v3.1.0...v4.0.0
---
 pkgs/development/python-modules/fints/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index ad7129411984..5cb94f04c61f 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -1,4 +1,7 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy27
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
 , bleach
 , mt-940
 , requests
@@ -8,15 +11,17 @@
 }:
 
 buildPythonPackage rec {
-  version = "3.1.0";
+  version = "4.0.0";
   pname = "fints";
-  disabled = isPy27;
+  disabled = pythonOlder "3.6";
+
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "python-fints";
     rev = "v${version}";
-    hash = "sha256-3frJIEZgVnZD2spWYIuEtUt7MVsU/Zj82HOB9fKYQWE=";
+    hash = "sha256-SREprcrIdeKVpL22IViexwiKmFfbT2UbKEmxtVm6iu0=";
   };
 
   propagatedBuildInputs = [ requests mt-940 sepaxml bleach ];
