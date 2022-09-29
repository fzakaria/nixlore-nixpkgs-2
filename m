From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.snowflake-sqlalchemy: disabled on older Python releases
Date: Thu, 29 Sep 2022 04:14:54 +0000
Message-ID: <193455.patch.9982deb565cc@nixpkgs.nixlore.dev>
In-Reply-To: <193455@nixpkgs.nixlore.dev>
References: <193455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193455/commits/9982deb565cc56100576fccd7b7a48daaaad9c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snowflake-sqlalchemy/default.nix            | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
index 9d600252fb67..33824e9f0247 100644
--- a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
@@ -1,18 +1,22 @@
-{ buildPythonPackage
-, lib
+{ lib
+, buildPythonPackage
 , fetchPypi
 , six
 , snowflake-connector-python
 , sqlalchemy
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "snowflake-sqlalchemy";
   version = "1.4.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-zKWDQSd8G1H+EFMYHHSVyAtJNxZ6+z1rkESi5dsVpVc=";
+    hash = "sha256-zKWDQSd8G1H+EFMYHHSVyAtJNxZ6+z1rkESi5dsVpVc=";
   };
 
   propagatedBuildInputs = [
@@ -23,11 +27,14 @@ buildPythonPackage rec {
 
   # Pypi does not include tests
   doCheck = false;
-  pythonImportsCheck = [ "snowflake.sqlalchemy" ];
+
+  pythonImportsCheck = [
+    "snowflake.sqlalchemy"
+  ];
 
   meta = with lib; {
     description = "Snowflake SQLAlchemy Dialect";
-    homepage = "https://www.snowflake.net/";
+    homepage = "https://github.com/snowflakedb/snowflake-sqlalchemy";
     license = licenses.asl20;
     maintainers = [ ];
   };
