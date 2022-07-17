From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.apache-beam: Add missing test dependency
Date: Sun, 17 Jul 2022 08:57:04 +0000
Message-ID: <181820.patch.20e2ce589da1@nixpkgs.nixlore.dev>
In-Reply-To: <181820@nixpkgs.nixlore.dev>
References: <181820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181820/commits/20e2ce589da1dac3c4f3d1ab95c072fec00d9522
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix    | 7 +++----
 pkgs/development/python-modules/testcontainers/default.nix | 7 ++++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 17e5389a5bbc..19e2cc827b94 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -37,8 +37,8 @@
 , sqlalchemy
 , tenacity
 , typing-extensions
-, scikit-learn
-}:
+, testcontainers
+, scikit-learn }:
 
 buildPythonPackage rec {
   pname = "apache-beam";
@@ -107,6 +107,7 @@ buildPythonPackage rec {
     scikit-learn
     sqlalchemy
     tenacity
+    testcontainers
   ];
 
   # Make sure we're running the tests for the actually installed
@@ -122,8 +123,6 @@ buildPythonPackage rec {
     #         container_init: Callable[[], Union[PostgresContainer, MySqlContainer]],
     #     E   NameError: name 'MySqlContainer' is not defined
     #
-    # Test relies on the testcontainers package, which is not currently (as of
-    # 2022-04-08) available in nixpkgs.
     "apache_beam/io/external/xlang_jdbcio_it_test.py"
 
     # These tests depend on the availability of specific servers backends.
diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index a690be883340..65c8ed8bf460 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -3,8 +3,7 @@
 , buildPythonPackage
 , deprecation
 , docker
-, wrapt
-}:
+, wrapt }:
 
 buildPythonPackage rec {
   pname = "testcontainers";
@@ -31,7 +30,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Allows using docker containers for functional and integration testing";
+    description = ''
+      Allows using docker containers for functional and integration testing
+    '';
     homepage = "https://github.com/testcontainers/testcontainers-python";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
