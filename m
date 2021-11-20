From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.dbt: add pytest check hook
Date: Sat, 20 Nov 2021 15:56:29 +0000
Message-ID: <146767.patch.fc77e1c377b0@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/fc77e1c377b002a561547b1b9310bf127a3592b2
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-bigquery/default.nix  | 8 ++++++++
 pkgs/development/python-modules/dbt-core/default.nix      | 5 +++++
 pkgs/development/python-modules/dbt-redshift/default.nix  | 5 +++++
 pkgs/development/python-modules/dbt-snowflake/default.nix | 5 +++++
 pkgs/development/python-modules/dbt/default.nix           | 5 +++++
 5 files changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index 46d52d47cb21..8afbb5778d61 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -8,6 +8,8 @@
 , google-api-core
 , googleapis-common-protos
 , dbt-core
+, autopep8
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -16,6 +18,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
+  buildInputs = [ autopep8 ];
+
   propagatedBuildInputs = [
     dbt-core
     protobuf
@@ -25,6 +29,10 @@ buildPythonPackage rec {
     googleapis-common-protos
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index c87ed17d792a..78ade0434782 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -21,6 +21,7 @@
 , idna
 , cffi
 , autopep8
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -52,6 +53,10 @@ buildPythonPackage rec {
     cffi
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index e7c4d7a803e3..35e2d937eb9f 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -5,6 +5,7 @@
 , boto3
 , dbt-core
 , dbt-postgres
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -19,6 +20,10 @@ buildPythonPackage rec {
     dbt-postgres
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 57a27043dc86..570970996ffd 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -6,6 +6,7 @@
 , requests
 , cryptography
 , dbt-core
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -21,6 +22,10 @@ buildPythonPackage rec {
     cryptography
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
index 56abbc1df936..b77b21a0a4f5 100644
--- a/pkgs/development/python-modules/dbt/default.nix
+++ b/pkgs/development/python-modules/dbt/default.nix
@@ -5,6 +5,7 @@
 , dbt-core
 , dbt-postgres
 , autopep8
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,10 @@ buildPythonPackage rec {
     dbt-postgres
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
