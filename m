From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/79] pythonPackages.cherrypy: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:00:59 +0000
Message-ID: <115365.patch.bc7403e8587c@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/bc7403e8587c74133868ba494b2b501acf00ec69
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cherrypy/17.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cherrypy/17.nix b/pkgs/development/python-modules/cherrypy/17.nix
index 2ee8eb3bd0ca..384f21890a97 100644
--- a/pkgs/development/python-modules/cherrypy/17.nix
+++ b/pkgs/development/python-modules/cherrypy/17.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, buildPythonPackage, fetchPypi
-, setuptools_scm
-, cheroot, contextlib2, portend, routes, six, zc_lockfile
-, backports_unittest-mock, objgraph, pathpy, pytest, pytestcov, backports_functools_lru_cache, requests_toolbelt
+, setuptools_scm, cheroot, contextlib2, portend, routes, six, zc_lockfile
+, backports_unittest-mock, objgraph, pathpy, pytestCheckHook, pytestcov, backports_functools_lru_cache, requests_toolbelt
 }:
 
 buildPythonPackage rec {
@@ -21,12 +20,12 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools_scm ];
 
   checkInputs = [
-    backports_unittest-mock objgraph pathpy pytest pytestcov backports_functools_lru_cache requests_toolbelt
+    backports_unittest-mock objgraph pathpy pytestCheckHook pytestcov backports_functools_lru_cache requests_toolbelt
   ];
 
-  checkPhase = ''
-    pytest ${lib.optionalString stdenv.isDarwin "--ignore=cherrypy/test/test_wsgi_unix_socket.py"}
-  '';
+  disabledTestPaths = lib.optionals stdenv.isDarwin [
+    "cherrypy/test/test_wsgi_unix_socket.py"
+  ];
 
   meta = with lib; {
     homepage = "https://www.cherrypy.org";
