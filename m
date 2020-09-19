From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.yq: make stdin a tty for tests
Date: Sat, 19 Sep 2020 14:32:41 +0000
Message-ID: <98282.patch.40a58cc65bec@nixpkgs.nixlore.dev>
In-Reply-To: <98282@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282/commits/40a58cc65bec0ed5b784178239e55f7c7ac969f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yq/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index ee768eaab756..f795a8fdfad6 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -10,6 +10,7 @@
 , flake8
 , jq
 , pytest
+, unixtools
 , toml
 }:
 
@@ -22,10 +23,6 @@ buildPythonPackage rec {
     sha256 = "1gp9q5w1bjbw7wmba5hm8ippwvkind0p02n07fqa9jlqglhxhm46";
   };
 
-  postPatch = ''
-    substituteInPlace test/test.py --replace "expect_exit_codes={0} if sys.stdin.isatty() else {2}" "expect_exit_codes={0}"
-  '';
-
   propagatedBuildInputs = [
     pyyaml
     xmltodict
@@ -35,6 +32,7 @@ buildPythonPackage rec {
   doCheck = true;
 
   checkInputs = [
+   unixtools.script
    pytest
    coverage
    flake8
@@ -42,7 +40,8 @@ buildPythonPackage rec {
    toml
   ];
 
-  checkPhase = "pytest ./test/test.py";
+  # tests fails if stdin is not a tty
+  checkPhase = "echo | script -c 'pytest ./test/test.py'";
 
   pythonImportsCheck = [ "yq" ];
 
