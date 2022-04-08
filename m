From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zimports: propagate tomli
Date: Fri, 08 Apr 2022 01:32:20 +0000
Message-ID: <167801.patch.689781a0692e@nixpkgs.nixlore.dev>
In-Reply-To: <167801@nixpkgs.nixlore.dev>
References: <167801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167801/commits/689781a0692e8f00769bac599524b410709da89c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zimports/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zimports/default.nix b/pkgs/development/python-modules/zimports/default.nix
index d4c6c6b7e474..dc9a61892405 100644
--- a/pkgs/development/python-modules/zimports/default.nix
+++ b/pkgs/development/python-modules/zimports/default.nix
@@ -4,8 +4,9 @@
 , buildPythonPackage
 , flake8-import-order
 , pyflakes
-, mock
+, tomli
 , setuptools
+, mock
 }:
 
 buildPythonPackage rec {
@@ -22,9 +23,10 @@ buildPythonPackage rec {
   disabled = !isPy3k;
 
   propagatedBuildInputs = [
-    pyflakes
     flake8-import-order
+    pyflakes
     setuptools
+    tomli
   ];
 
   checkInputs = [
