From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python310Packages.flask-mongoengine: move to pyproject
Date: Tue, 21 Feb 2023 10:20:57 +0000
Message-ID: <217484.patch.a5affaae7e4c@nixpkgs.nixlore.dev>
In-Reply-To: <217484@nixpkgs.nixlore.dev>
References: <217484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217484/commits/a5affaae7e4cfdb88e173450e0e45c3239df886e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-mongoengine/default.nix         | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 21003b9f9296..9adecc5968d4 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -7,6 +7,8 @@
 , markupsafe
 , mongoengine
 , pythonOlder
+, setuptools
+, setuptools-scm
 , typing-extensions
 , wtforms
 }:
@@ -14,7 +16,7 @@
 buildPythonPackage rec {
   pname = "flask-mongoengine";
   version = "1.0.0";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -25,6 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-YqEtW02VvEeUsLIHLz6+V6juMtWPEIk2tLoKTUdY6YE=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     email-validator
     flask
