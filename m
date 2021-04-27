From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgspecial: add configobj to checkInputs
Date: Tue, 27 Apr 2021 23:13:57 +0000
Message-ID: <120949.patch.1d298e1a8f3c@nixpkgs.nixlore.dev>
In-Reply-To: <120949@nixpkgs.nixlore.dev>
References: <120949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120949/commits/1d298e1a8f3c48afc84c6ddc97f022eb64d97c43
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgspecial/default.nix       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pgspecial/default.nix b/pkgs/development/python-modules/pgspecial/default.nix
index d0cbf5bafe41..497bd6d5a93d 100644
--- a/pkgs/development/python-modules/pgspecial/default.nix
+++ b/pkgs/development/python-modules/pgspecial/default.nix
@@ -1,4 +1,11 @@
-{ lib, buildPythonPackage, fetchPypi, pytest, psycopg2, click, sqlparse }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, psycopg2
+, click
+, sqlparse
+, configobj }:
 
 buildPythonPackage rec {
   pname = "pgspecial";
@@ -9,13 +16,12 @@ buildPythonPackage rec {
     sha256 = "b68feb0005f57861573d3fbb82c5c777950decfbb2d1624af57aec825db02c02";
   };
 
-  checkInputs = [ pytest ];
+  checkInputs = [
+    pytestCheckHook
+    configobj
+  ];
   propagatedBuildInputs = [ click sqlparse psycopg2 ];
 
-  checkPhase = ''
-    find tests -name \*.pyc -delete
-    py.test tests
-  '';
 
   meta = with lib; {
     description = "Meta-commands handler for Postgres Database";
