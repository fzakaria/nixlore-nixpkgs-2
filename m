From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.sqlparse: install manpage
Date: Thu, 10 Dec 2020 11:35:59 +0000
Message-ID: <106541.patch.97cbfe18015c@nixpkgs.nixlore.dev>
In-Reply-To: <106541@nixpkgs.nixlore.dev>
References: <106541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106541/commits/97cbfe18015c4df1334302920a8aaeffbfdb332a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlparse/default.nix       | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index 635111b95d9e..3ee59c391f88 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -1,7 +1,8 @@
-{ stdenv
+{ lib
 , buildPythonPackage
 , fetchPypi
-, pytest
+, installShellFiles
+, pytestCheckHook
 , isPy3k
 }:
 
@@ -9,20 +10,22 @@ buildPythonPackage rec {
   pname = "sqlparse";
   version = "0.4.1";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0f91fd2e829c44362cbcfab3e9ae12e22badaa8a29ad5ff599f9ec109f0454e8";
   };
 
-  checkInputs = [ pytest ];
-  checkPhase = ''
-    py.test
-  '';
+  nativeBuildInputs = [ installShellFiles ];
 
-  # Package supports 3.x, but tests are clearly 2.x only.
-  doCheck = !isPy3k;
+  checkInputs = [ pytestCheckHook ];
 
-  meta = with stdenv.lib; {
+  postInstall = ''
+    installManPage docs/sqlformat.1
+  '';
+
+  meta = with lib; {
     description = "Non-validating SQL parser for Python";
     longDescription = ''
       Provides support for parsing, splitting and formatting SQL statements.
@@ -30,5 +33,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/andialbrecht/sqlparse";
     license = licenses.bsd3;
   };
-
 }
