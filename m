From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.dbt: fix silent fetch Pypi package failure
Date: Sat, 20 Nov 2021 15:56:30 +0000
Message-ID: <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/4e2ea650de8e9140114b9f42437b93f3f1f489a6
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-bigquery/default.nix   |  5 +--
 .../python-modules/dbt-core/default.nix       | 15 +------
 .../python-modules/dbt-extractor/default.nix  | 22 +++++++++--
 .../python-modules/dbt-postgres/default.nix   |  5 +--
 .../python-modules/dbt-redshift/default.nix   |  2 +-
 .../python-modules/dbt-snowflake/default.nix  |  2 +-
 .../python-modules/dbt/default.nix            | 39 -------------------
 .../python-modules/mashumaro/default.nix      |  5 +--
 .../minimal-snowplow-tracker/default.nix      |  2 +-
 pkgs/top-level/python-packages.nix            |  4 +-
 10 files changed, 28 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dbt/default.nix

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index 8afbb5778d61..65bcc3722e82 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -8,7 +8,6 @@
 , google-api-core
 , googleapis-common-protos
 , dbt-core
-, autopep8
 , pytestCheckHook
 }:
 
@@ -18,8 +17,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  buildInputs = [ autopep8 ];
-
   propagatedBuildInputs = [
     dbt-core
     protobuf
@@ -35,7 +32,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-0X6I1LNTSlgI/+/RlUxp3zzpPkrJuHIZaR6+s4SzSdM=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 78ade0434782..1d39aea73669 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -17,10 +17,6 @@
 , dbt-extractor
 , typing
 , werkzeug
-, requests
-, idna
-, cffi
-, autopep8
 , pytestCheckHook
 }:
 
@@ -30,8 +26,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  buildInputs = [ autopep8 ];
-
   propagatedBuildInputs = [
     jinja2
     agate
@@ -48,18 +42,13 @@ buildPythonPackage rec {
     dbt-extractor
     typing
     werkzeug
-    requests
-    idna
-    cffi
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
+  checkInputs = [ pytestCheckHook ];
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-dGJsHjKs/D9JESt3Ap2sjdaQLBPb/uGE505ln+KM5Rs=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-extractor/default.nix b/pkgs/development/python-modules/dbt-extractor/default.nix
index bb77155e30ce..09059271f523 100644
--- a/pkgs/development/python-modules/dbt-extractor/default.nix
+++ b/pkgs/development/python-modules/dbt-extractor/default.nix
@@ -2,22 +2,36 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
-, autopep8
+, pkg-config
+, rustPlatform
+, libiconv
+, stdenv
+, toml
 }:
 
 buildPythonPackage rec {
-  pname = "dbt-extractor";
+  pname = "dbt_extractor";
   version = "0.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-lUxMKxO9pkY3I8IM071GWtPPMGLShOpXE7YF/tz440Q=";
+  };
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-WGcuNvq5iMhJppNAWSDuGEIfJyRcSOX57PSWNp7TGoU=";
   };
 
-  buildInputs = [ autopep8 ];
+  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
+
+  checkInputs = [ toml ];
 
   meta = with lib; {
     description = "Jinja processor utilities for dbt";
diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index c92ecfc4f28f..dfa323ccab2b 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , pythonOlder
 , psycopg2
-, autopep8
 }:
 
 buildPythonPackage rec {
@@ -14,11 +13,9 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-AMytEfzj5NQ/fobDmz6BOSQVMYntgojppyGyCz3IIqg=";
   };
 
-  buildInputs = [ autopep8 ];
-
   propagatedBuildInputs = [ psycopg2 ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index 35e2d937eb9f..ffaf0c1d4d8f 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-ecKfDAMnQf3+/7I/k4jr9lnJuCqnCyKIhteedjvb7PI=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 570970996ffd..bc13472ba3a3 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-9jVGO8+idqw02WA/KAjao8OkS7HzYgnv/5zzURHQAU4=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
deleted file mode 100644
index b77b21a0a4f5..000000000000
--- a/pkgs/development/python-modules/dbt/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, fetchPypi
-, buildPythonPackage
-, pythonOlder
-, dbt-core
-, dbt-postgres
-, autopep8
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "dbt";
-  version = "0.21.0";
-
-  disabled = pythonOlder "3.7";
-
-  buildInputs = [ autopep8 ];
-
-  propagatedBuildInputs = [
-    dbt-core
-    dbt-postgres
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
-  };
-
-  meta = with lib; {
-    description = "CLI tool for managing data transformation";
-    homepage = "https://getdbt.com";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ shikanime ];
-  };
-}
diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
index 59db34de4211..88b3ce7b1358 100644
--- a/pkgs/development/python-modules/mashumaro/default.nix
+++ b/pkgs/development/python-modules/mashumaro/default.nix
@@ -7,7 +7,6 @@
 , pyyaml
 , backports-datetime-fromisoformat
 , typing-extensions
-, autopep8
 , isPy36
 }:
 
@@ -19,11 +18,9 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash = "sha256-NDtuLT5DLjGXNojEyIIdzW70H9MyZLmSr8Suy/0VXxg=";
   };
 
-  buildInputs = [ autopep8 ];
-
   propagatedBuildInputs = [
     msgpack
     pyyaml
diff --git a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
index 86fa809cb908..7e85677423d8 100644
--- a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
+++ b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+    hash= "sha256-rKv3Vy2w5/XL9pg9SV7vVAgfcb45IzDrOq25zLOdqqQ=";
   };
 
   buildInputs = [ autopep8 ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5849ff37b853..76d06df45c52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2115,8 +2115,6 @@ in {
 
   dbfread = callPackage ../development/python-modules/dbfread { };
 
-  dbt = callPackage ../development/python-modules/dbt { };
-
   dbt-core = callPackage ../development/python-modules/dbt-core { };
 
   dbt-bigquery = callPackage ../development/python-modules/dbt-bigquery { };
@@ -5189,6 +5187,8 @@ in {
 
   mautrix-appservice = self.mautrix; # alias 2019-12-28
 
+  maturin = callPackage ../development/python-modules/maturin { };
+
   maxcube-api = callPackage ../development/python-modules/maxcube-api { };
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
