From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.flask-sqlalchemy: update homepage, switch to pytestCheckHook, normalize pname
Date: Wed, 30 Mar 2022 00:07:35 +0000
Message-ID: <166341.patch.92bb62c5a5e0@nixpkgs.nixlore.dev>
In-Reply-To: <166341@nixpkgs.nixlore.dev>
References: <166341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166341/commits/92bb62c5a5e002c2be6d5cd398b159fef26b5039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-sqlalchemy/default.nix   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/flask-sqlalchemy/default.nix b/pkgs/development/python-modules/flask-sqlalchemy/default.nix
index 421bc95332b2..d82d23e789ec 100644
--- a/pkgs/development/python-modules/flask-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/flask-sqlalchemy/default.nix
@@ -1,24 +1,21 @@
-{ lib, buildPythonPackage, fetchPypi, flask, mock, sqlalchemy, pytest }:
+{ lib, buildPythonPackage, fetchPypi, flask, mock, sqlalchemy, pytestCheckHook }:
 
 buildPythonPackage rec {
-  pname = "Flask-SQLAlchemy";
+  pname = "flask-sqlalchemy";
   version = "2.5.1";
 
   src = fetchPypi {
-    inherit pname version;
+  pname = "Flask-SQLAlchemy";
+    inherit version;
     sha256 = "2bda44b43e7cacb15d4e05ff3cc1f8bc97936cc464623424102bfc2c35e95912";
   };
 
   propagatedBuildInputs = [ flask sqlalchemy ];
-  checkInputs = [ mock pytest ];
-
-  checkPhase = ''
-    pytest
-  '';
+  checkInputs = [ mock pytestCheckHook ];
 
   meta = with lib; {
     description = "SQLAlchemy extension for Flask";
-    homepage = "http://flask-sqlalchemy.pocoo.org/";
+    homepage = "https://flask-sqlalchemy.palletsprojects.com/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ gerschtli ];
   };
