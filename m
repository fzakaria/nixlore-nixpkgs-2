From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.unidiff: 0.7.3 -> 0.7.4
Date: Sun, 10 Jul 2022 17:44:26 +0000
Message-ID: <181003.patch.4578f6997d03@nixpkgs.nixlore.dev>
In-Reply-To: <181003@nixpkgs.nixlore.dev>
References: <181003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181003/commits/4578f6997d035a88bda8d515a1599f15f84601f9
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matiasb/python-unidiff/releases/tag/v0.7.4
---
 pkgs/development/python-modules/unidiff/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unidiff/default.nix b/pkgs/development/python-modules/unidiff/default.nix
index 4c776070ae6e..8fe8a760cf09 100644
--- a/pkgs/development/python-modules/unidiff/default.nix
+++ b/pkgs/development/python-modules/unidiff/default.nix
@@ -1,14 +1,18 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, python }:
 
 buildPythonPackage rec {
   pname = "unidiff";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-1fLlOpoA2zIkqMNjSbU4Dg4i0a7GxpSxT7lIPuk8YgU=";
+    sha256 = "2bbcbc986e1fb97f04b1d7b864aa6002ab02f4d8a996bf03aa6e5a81447d1fc5";
   };
 
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s tests/
+  '';
+
   pythonImportsCheck = [ "unidiff" ];
 
   meta = with lib; {
