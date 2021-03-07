From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/81] pythonPackages.cassandra-driver: switch to disabledTestPaths, format
Date: Sun, 07 Mar 2021 01:13:03 +0000
Message-ID: <115303.patch.ee8a869d99f9@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/ee8a869d99f97d08988b9c8538394ef3401cd0e3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cassandra-driver/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 55468ba0fdf7..99c6e24e486d 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -32,7 +32,9 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ cython ];
+
   buildInputs = [ libev ];
+
   propagatedBuildInputs = [ six geomet ]
     ++ lib.optionals (pythonOlder "3.4") [ futures ];
 
@@ -46,9 +48,6 @@ buildPythonPackage rec {
     # increase tolerance for time-based test
     substituteInPlace tests/unit/io/utils.py --replace 'delta=.15' 'delta=.3'
   '';
-  postCheck = ''
-    unset NIX_REDIRECTS LD_PRELOAD
-  '';
 
   checkInputs = [
     pytestCheckHook
@@ -66,9 +65,13 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [
     "tests/unit"
+  ];
+
+  disabledTestPaths = [
     # requires puresasl
-    "--ignore=tests/unit/advanced/test_auth.py"
+    "tests/unit/advanced/test_auth.py"
   ];
+
   disabledTests = [
     # doesn't seem to be intended to be run directly
     "_PoolTests"
@@ -76,6 +79,10 @@ buildPythonPackage rec {
     "test_connection_initialization"
   ];
 
+  postCheck = ''
+    unset NIX_REDIRECTS LD_PRELOAD
+  '';
+
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";
     homepage = "http://datastax.github.io/python-driver";
