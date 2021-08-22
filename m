From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.pyodbc: add import check
Date: Sun, 22 Aug 2021 03:48:12 +0000
Message-ID: <135174.patch.455d2341ffa6@nixpkgs.nixlore.dev>
In-Reply-To: <135174@nixpkgs.nixlore.dev>
References: <135174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135174/commits/455d2341ffa64372b4c468938e6eaa808e7edf1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyodbc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyodbc/default.nix b/pkgs/development/python-modules/pyodbc/default.nix
index 37e7137d3b8f..59457d6fcca6 100644
--- a/pkgs/development/python-modules/pyodbc/default.nix
+++ b/pkgs/development/python-modules/pyodbc/default.nix
@@ -3,7 +3,7 @@
 buildPythonPackage rec {
   pname = "pyodbc";
   version = "4.0.32";
-  disabled = isPyPy;  # use pypypdbc instead
+  disabled = isPyPy; # use pypypdbc instead
 
   src = fetchPypi {
     inherit pname version;
@@ -14,6 +14,8 @@ buildPythonPackage rec {
 
   doCheck = false; # tests require a database server
 
+  pythonImportsCheck = [ "pyodbc" ];
+
   meta = with lib; {
     description = "Python ODBC module to connect to almost any database";
     homepage = "https://github.com/mkleehammer/pyodbc";
