From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/81] pythonPackages.APScheduler: run tests again
Date: Sun, 07 Mar 2021 01:12:55 +0000
Message-ID: <115303.patch.3daddab0a5a7@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/3daddab0a5a755fd588529cadddf7ee672d021b6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/APScheduler/default.nix      | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/APScheduler/default.nix b/pkgs/development/python-modules/APScheduler/default.nix
index 32a9dda6c876..507147dc8d6f 100644
--- a/pkgs/development/python-modules/APScheduler/default.nix
+++ b/pkgs/development/python-modules/APScheduler/default.nix
@@ -1,8 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, setuptools_scm
-, pytest
+, setuptools-scm
+, pytestCheckHook
 , pytestcov
 , sqlalchemy
 , tornado
@@ -29,11 +29,11 @@ buildPythonPackage rec {
   };
 
   buildInputs = [
-    setuptools_scm
+    setuptools-scm
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     pytestcov
     sqlalchemy
     tornado
@@ -51,18 +51,11 @@ buildPythonPackage rec {
     setuptools
   ] ++ lib.optional (!isPy3k) futures;
 
-  checkPhase = ''
-    py.test
-  '';
-
   pythonImportsCheck = [ "apscheduler" ];
 
-  # Somehow it cannot find pytestcov
-  doCheck = false;
-
   meta = with lib; {
     description = "A Python library that lets you schedule your Python code to be executed";
-    homepage = "https://pypi.python.org/pypi/APScheduler/";
+    homepage = "https://github.com/agronholm/apscheduler";
     license = licenses.mit;
   };
 }
