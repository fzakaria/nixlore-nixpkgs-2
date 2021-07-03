From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Address review feedback.
Date: Sat, 03 Jul 2021 04:11:56 +0000
Message-ID: <129072.patch.ca5392d10999@nixpkgs.nixlore.dev>
In-Reply-To: <129072@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072/commits/ca5392d10999acf190a89e1cce398e2274dccb7b
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasette/template-sql.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasette/template-sql.nix b/pkgs/development/python-modules/datasette/template-sql.nix
index c4539cf41b8a..53228a9ec987 100644
--- a/pkgs/development/python-modules/datasette/template-sql.nix
+++ b/pkgs/development/python-modules/datasette/template-sql.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage, fetchFromGitHub, lib,
-  datasette, pytest, pytest-asyncio, sqlite-utils }:
+  datasette, pytestCheckHook, pytest, pytest-asyncio, sqlite-utils }:
 
 buildPythonPackage rec {
   pname = "datasette-template-sql";
@@ -14,7 +14,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ datasette ];
 
-  checkInputs = [ pytest pytest-asyncio sqlite-utils ];
+  checkInputs = [ pytestCheckHook pytest pytest-asyncio sqlite-utils ];
+
+  pythonImportsCheck = [ "datasette_template_sql" ];
 
   meta = with lib; {
     description = "Datasette plugin for executing SQL queries from templates";
