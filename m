From: "Zak B. Elep" <zakame@zakame.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.versionfinder: use pytestCheckHook
Date: Sun, 17 Oct 2021 07:22:29 +0000
Message-ID: <141949.patch.c856904cb527@nixpkgs.nixlore.dev>
In-Reply-To: <141949@nixpkgs.nixlore.dev>
References: <141949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141949/commits/c856904cb527f2bcfd6ebeab5407b34051629978
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/versionfinder/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/versionfinder/default.nix b/pkgs/development/python-modules/versionfinder/default.nix
index a6c36e07c51e..69d77551fcd3 100644
--- a/pkgs/development/python-modules/versionfinder/default.nix
+++ b/pkgs/development/python-modules/versionfinder/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, GitPython, pytest, backoff, requests }:
+{ lib, buildPythonPackage, fetchFromGitHub, GitPython, pytestCheckHook, backoff, requests }:
 
 buildPythonPackage rec {
   pname = "versionfinder";
@@ -17,10 +17,15 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     requests
   ];
 
+  disabledTestPaths = [
+    # acceptance tests use the network
+    "versionfinder/tests/test_acceptance.py"
+  ];
+
   pythonImportsCheck = [ "versionfinder" ];
 
   meta = with lib; {
