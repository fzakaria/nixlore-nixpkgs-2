From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.flask-httpauth: update disabled
Date: Thu, 27 Apr 2023 23:36:27 +0000
Message-ID: <228620.patch.a18cff224c9a@nixpkgs.nixlore.dev>
In-Reply-To: <228620@nixpkgs.nixlore.dev>
References: <228620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228620/commits/a18cff224c9a25ae9b241d4b75a1402a8a52534c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-httpauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
index 77b915096de6..b200edd62be6 100644
--- a/pkgs/development/python-modules/flask-httpauth/default.nix
+++ b/pkgs/development/python-modules/flask-httpauth/default.nix
@@ -1,10 +1,10 @@
 { lib
-, python
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
 , setuptools
 , flask
+, pythonOlder
  }:
 
 buildPythonPackage rec {
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   version = "4.8.0";
   format = "pyproject";
 
-  disabled = python.pythonOlder "3";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "Flask-HTTPAuth";
