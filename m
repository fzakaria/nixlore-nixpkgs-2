From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mariadb: 1.1.4 -> 1.1.7
Date: Wed, 04 Oct 2023 18:17:16 +0000
Message-ID: <259041.patch.686f7c95a783@nixpkgs.nixlore.dev>
In-Reply-To: <259041@nixpkgs.nixlore.dev>
References: <259041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259041/commits/686f7c95a78319c1adbb8d26da39310558ca06a0
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mariadb-corporation/mariadb-connector-python/compare/v1.1.4...v1.1.7
---
 .../python-modules/mariadb/default.nix        | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
index 54e31065a089..ef9b1361df59 100644
--- a/pkgs/development/python-modules/mariadb/default.nix
+++ b/pkgs/development/python-modules/mariadb/default.nix
@@ -1,19 +1,33 @@
-{ buildPythonPackage, fetchPypi, libmysqlclient, lib, pythonOlder }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, libmysqlclient
+, pythonOlder
+, packaging
+, setuptools
+}:
 
 buildPythonPackage rec {
   pname = "mariadb";
-  version = "1.1.4";
+  version = "1.1.7";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-c6CsvSrOOB7BvPxhztenmlGeZsAsJOEq5tJ7qgNxeHY=";
-    extension = "zip";
+  src = fetchFromGitHub {
+    owner = "mariadb-corporation";
+    repo = "mariadb-connector-python";
+    rev = "v${version}";
+    hash = "sha256-OBtGIet7e0So5eaQFT2Q1GSfUzQVkcGxVE5ghCDqri8=";
   };
 
   nativeBuildInputs = [
     libmysqlclient
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    packaging
   ];
 
   # Requires a running MariaDB instance
