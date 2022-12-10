From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.clickclick: drop isPy36 reference
Date: Sat, 10 Dec 2022 09:52:38 +0000
Message-ID: <205430.patch.5143e438e271@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/5143e438e27194d929859d4e248f4dd227f3cd38
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.6 was dropped a while ago.
---
 pkgs/development/python-modules/clickclick/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index 8aeb73bb25b2..00bf8aba4709 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy36, flake8, click, pyyaml, six, pytestCheckHook, pytest-cov }:
+{ lib, buildPythonPackage, fetchFromGitHub, flake8, click, pyyaml, six, pytestCheckHook, pytest-cov }:
 
 buildPythonPackage rec {
   pname = "clickclick";
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   # test_cli asserts on exact quoting style of output
   disabledTests = [
     "test_cli"
-  ] ++ lib.optionals isPy36 [
-    "test_choice_default"
   ];
 
   meta = with lib; {
