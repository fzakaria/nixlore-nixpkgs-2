From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.flask-autoindex: disable on unsupported Python releases
Date: Fri, 24 Feb 2023 10:42:39 +0000
Message-ID: <218001.patch.b958cbfeac0c@nixpkgs.nixlore.dev>
In-Reply-To: <218001@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001/commits/b958cbfeac0c4805d2ddda309d0a0addde3e66f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-autoindex/default.nix         | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
index d770ce55c8c8..5ca5f21e2eb7 100644
--- a/pkgs/development/python-modules/flask-autoindex/default.nix
+++ b/pkgs/development/python-modules/flask-autoindex/default.nix
@@ -1,16 +1,17 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , flask
 , flask-silk
-, future
-, pathlib
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "flask-autoindex";
   version = "0.6.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "Flask-AutoIndex";
@@ -21,9 +22,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     flask
     flask-silk
-    future
-  ] ++ lib.optionals (pythonOlder "3.4") [
-    pathlib
   ];
 
   pythonImportsCheck = [
