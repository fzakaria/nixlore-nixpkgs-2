From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.dbt: fix packages resolutions
Date: Sat, 20 Nov 2021 15:56:31 +0000
Message-ID: <146767.patch.e63076f919f6@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/e63076f919f6797c0bcb6b2397d09569c6e7c758
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-bigquery/default.nix   |  9 +---
 .../python-modules/dbt-core/default.nix       | 11 +++--
 .../python-modules/dbt-postgres/default.nix   | 15 +++++--
 .../python-modules/dbt-redshift/default.nix   |  9 +---
 .../python-modules/dbt-snowflake/default.nix  | 14 ++++---
 .../python-modules/hologram/default.nix       | 42 +++++++++++++++++++
 .../python-modules/mashumaro/default.nix      |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 8 files changed, 77 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/hologram/default.nix

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index 65bcc3722e82..bdf4d3050332 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -8,12 +8,11 @@
 , google-api-core
 , googleapis-common-protos
 , dbt-core
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "dbt-bigquery";
-  version = "0.21.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.7";
 
@@ -26,13 +25,9 @@ buildPythonPackage rec {
     googleapis-common-protos
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0X6I1LNTSlgI/+/RlUxp3zzpPkrJuHIZaR6+s4SzSdM=";
+    hash = "sha256-4iRC8A/OwVXcv+i+NRoRw1kT+27dEb1eUvr8Mhir0S4=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 1d39aea73669..33fab3795791 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "dbt-core";
-  version = "0.21.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.7";
 
@@ -44,11 +44,16 @@ buildPythonPackage rec {
     werkzeug
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "Jinja2==2.11.3" "Jinja2>=2.11.3"
+  '';
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dGJsHjKs/D9JESt3Ap2sjdaQLBPb/uGE505ln+KM5Rs=";
+    hash = "sha256-kL3gHQeLHWc9xJC53v/wfn87cCuSDGX+rm+yfgfOc9I=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index dfa323ccab2b..fe75754d9e30 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -2,21 +2,30 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
+, dbt-core
 , psycopg2
 }:
 
 buildPythonPackage rec {
   pname = "dbt-postgres";
-  version = "0.21.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.7";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "psycopg2-binary" "psycopg2"
+  '';
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AMytEfzj5NQ/fobDmz6BOSQVMYntgojppyGyCz3IIqg=";
+    hash = "sha256-eOrEulixIEBx3oTbaaxE3Gg3K2gNo5h5QoJhM48SKZI=";
   };
 
-  propagatedBuildInputs = [ psycopg2 ];
+  propagatedBuildInputs = [
+    dbt-core
+    psycopg2
+  ];
 
   meta = with lib; {
     description = "Postgres adpter plugin for dbt";
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index ffaf0c1d4d8f..7a64774d510b 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -5,12 +5,11 @@
 , boto3
 , dbt-core
 , dbt-postgres
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "dbt-redshift";
-  version = "0.21.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.7";
 
@@ -20,13 +19,9 @@ buildPythonPackage rec {
     dbt-postgres
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ecKfDAMnQf3+/7I/k4jr9lnJuCqnCyKIhteedjvb7PI=";
+    hash = "sha256-ZBkhKxxUA1jyubMkCPzmvqyTh8QPgQ2Y33gEOV6Sc78=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index bc13472ba3a3..8489c4c1f40b 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -3,32 +3,34 @@
 , buildPythonPackage
 , pythonOlder
 , snowflake-connector-python
+, keyring
 , requests
 , cryptography
 , dbt-core
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "dbt-snowflake";
-  version = "0.21.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.7";
 
   propagatedBuildInputs = [
     dbt-core
     snowflake-connector-python
+    keyring
     requests
     cryptography
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "snowflake-connector-python[secure-local-storage]>=2.4.1,<2.8.0" "snowflake-connector-python>=2.4.1,<2.8.0"
+  '';
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9jVGO8+idqw02WA/KAjao8OkS7HzYgnv/5zzURHQAU4=";
+    hash = "sha256-omMnTWr0MO3+M89XtEx+ulinMBfsixyCyzCyXkK+mhw=";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/hologram/default.nix b/pkgs/development/python-modules/hologram/default.nix
new file mode 100644
index 000000000000..e8fb5dbe7150
--- /dev/null
+++ b/pkgs/development/python-modules/hologram/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, python-dateutil
+, jsonschema
+, dataclasses
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "hologram";
+  version = "0.0.14";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    python-dateutil
+    jsonschema
+  ] ++ lib.optionals (pythonOlder "3.7") [
+    dataclasses
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "jsonschema<3.2,>=3.0" "jsonschema>=3.0"
+  '';
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/We9Bp5GgeHSpEffl2xlBg16kP7n9rhNEz/ZlY2wdOw=";
+  };
+
+  meta = with lib; {
+    description = "CLI tool for managing data transformation";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
index 88b3ce7b1358..279f254a2794 100644
--- a/pkgs/development/python-modules/mashumaro/default.nix
+++ b/pkgs/development/python-modules/mashumaro/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     msgpack
     pyyaml
     typing-extensions
-  ] ++ lib.optionals isPy36 [
+  ] ++ lib.optionals (pythonOlder "3.6") [
     dataclasses
     backports-datetime-fromisoformat
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76d06df45c52..c8eeee8d64be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3911,6 +3911,8 @@ in {
 
   holidays = callPackage ../development/python-modules/holidays { };
 
+  hologram = callPackage ../development/python-modules/hologram { };
+
   holoviews = callPackage ../development/python-modules/holoviews { };
 
   homeassistant-pyozw = callPackage ../development/python-modules/homeassistant-pyozw { };
