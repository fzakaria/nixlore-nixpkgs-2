From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.hy: fix version
Date: Tue, 03 May 2022 19:04:11 +0000
Message-ID: <171432.patch.927dffd2a7ec@nixpkgs.nixlore.dev>
In-Reply-To: <171432@nixpkgs.nixlore.dev>
References: <171432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171432/commits/927dffd2a7ec609c19f02c865a108e4dd5ee1830
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/hy/default.nix b/pkgs/development/python-modules/hy/default.nix
index e5b7b9fd578d..e37923afad3c 100644
--- a/pkgs/development/python-modules/hy/default.nix
+++ b/pkgs/development/python-modules/hy/default.nix
@@ -4,10 +4,12 @@
 , colorama
 , fetchFromGitHub
 , funcparserlib
+, hy
 , pytestCheckHook
 , python
 , pythonOlder
 , rply
+, testers
 , hyDefinedPythonPackages ? python-packages: [] /* Packages like with python.withPackages */
 }:
 
@@ -25,6 +27,9 @@ buildPythonPackage rec {
     sha256 = "sha256-MBzp3jqBg/kH233wcgYYHc+Yg9GuOaBsXIfjFDihD1E=";
   };
 
+  # https://github.com/hylang/hy/blob/1.0a4/get_version.py#L9-L10
+  HY_VERSION = version;
+
   propagatedBuildInputs = [
     colorama
     funcparserlib
@@ -50,6 +55,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hy" ];
 
+  passthru.tests.version =  testers.testVersion {
+    package = hy;
+    command = "hy -v";
+  };
+
   meta = with lib; {
     description = "Python to/from Lisp layer";
     homepage = "https://github.com/hylang/hy";
