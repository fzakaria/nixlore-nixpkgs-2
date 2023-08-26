From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pathspec: 0.11.0 -> 0.11.2
Date: Sat, 26 Aug 2023 11:36:37 +0000
Message-ID: <251585.patch.a29008805186@nixpkgs.nixlore.dev>
In-Reply-To: <251585@nixpkgs.nixlore.dev>
References: <251585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251585/commits/a290088051863353e97f1e556c434f12093be17a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cpburnz/python-pathspec/blob/v0.11.2/CHANGES.rst
---
 pkgs/development/python-modules/pathspec/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
index b43bcdb2382b1..450b1c65d8134 100644
--- a/pkgs/development/python-modules/pathspec/default.nix
+++ b/pkgs/development/python-modules/pathspec/default.nix
@@ -14,12 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pathspec";
-  version = "0.11.0";
+  version = "0.11.2";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ZNM41OCRTpHBeSMh5pB7Wlk/GrGFHef8JpVXohsw67w=";
+    hash = "sha256-4NjQrC8S2mGVbrIwa2n5RptC9N6w88tu1HuczpmWztM=";
   };
 
   nativeBuildInputs = [
@@ -38,11 +40,11 @@ buildPythonPackage rec {
     inherit awsebcli black hatchling yamllint;
   };
 
-  meta = {
+  meta = with lib; {
     description = "Utility library for gitignore-style pattern matching of file paths";
     homepage = "https://github.com/cpburnz/python-path-specification";
     changelog = "https://github.com/cpburnz/python-pathspec/blob/v${version}/CHANGES.rst";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ copumpkin ];
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ copumpkin ];
   };
 }
