From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python3Packages.pynut2: disable tests
Date: Wed, 19 Jan 2022 21:37:05 +0000
Message-ID: <155728.patch.1c04319637ba@nixpkgs.nixlore.dev>
In-Reply-To: <155728@nixpkgs.nixlore.dev>
References: <155728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155728/commits/1c04319637baa126907308715c8f2fcdf992ce80
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynut2/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
index a530007e91e0..11313dcadc69 100644
--- a/pkgs/development/python-modules/pynut2/default.nix
+++ b/pkgs/development/python-modules/pynut2/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , requests
-#, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -20,13 +19,11 @@ buildPythonPackage rec {
     requests
   ];
 
-  # tests are completely broken, wrong imports and old api
-  #checkInputs = [
-  #  pytestCheckHook
-  #];
-
   pythonImportsCheck = [ "pynut2.nut2" ];
 
+  # tests are unmaintained and broken
+  doCheck = false;
+
   meta = with lib; {
     description = "API overhaul of PyNUT, a Python library to allow communication with NUT (Network UPS Tools) servers.";
     homepage = "https://github.com/mezz64/python-nut2";
