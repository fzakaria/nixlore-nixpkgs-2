From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.dbt: init at 0.21.0
Date: Sat, 20 Nov 2021 15:56:27 +0000
Message-ID: <146767.patch.89a24cd3a93b@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/89a24cd3a93b03b6936da7b8e184e8188a0865de
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-bigquery/default.nix   | 39 +++++++++++++++++++
 .../python-modules/dbt-core/default.nix       | 27 +++++++++++++
 .../python-modules/dbt-postgres/default.nix   | 27 +++++++++++++
 .../python-modules/dbt-redshift/default.nix   | 31 +++++++++++++++
 .../python-modules/dbt-snowflake/default.nix  | 35 +++++++++++++++++
 .../python-modules/dbt/default.nix            | 37 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 12 ++++++
 7 files changed, 208 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbt-bigquery/default.nix
 create mode 100644 pkgs/development/python-modules/dbt-core/default.nix
 create mode 100644 pkgs/development/python-modules/dbt-postgres/default.nix
 create mode 100644 pkgs/development/python-modules/dbt-redshift/default.nix
 create mode 100644 pkgs/development/python-modules/dbt-snowflake/default.nix
 create mode 100644 pkgs/development/python-modules/dbt/default.nix

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
new file mode 100644
index 000000000000..073b8473a99c
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, autopep8
+, protobuf
+, google-cloud-core
+, google-cloud-bigquery
+, google-api-core
+, googleapis-common-protos
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-bigquery";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    autopep8
+    protobuf
+    google-cloud-core
+    google-cloud-bigquery
+    google-api-core
+    googleapis-common-protos
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "BigQuery adpter plugin for dbt";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
new file mode 100644
index 000000000000..66995f328405
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, autopep8
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-core";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [ autopep8 ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "CLI tool for managing data transformation";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
new file mode 100644
index 000000000000..5704b3f92f36
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, autopep8
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-postgres";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [ autopep8 ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "Postgres adpter plugin for dbt";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
new file mode 100644
index 000000000000..f025f6e57c1f
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, boto3
+, dbt-postgres
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-redshift";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    boto3
+    dbt-postgres
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "Amazon Redshift adpter plugin for dbt";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
new file mode 100644
index 000000000000..8479e40525b1
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, snowflake-connector-python
+, autopep8
+, requests
+, cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-snowflake";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    autopep8
+    snowflake-connector-python
+    requests
+    cryptography
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "Snowflake adpter plugin for dbt";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
new file mode 100644
index 000000000000..faed204ca2d9
--- /dev/null
+++ b/pkgs/development/python-modules/dbt/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, dbt-core
+, dbt-postgres
+, dbt-bigquery
+, dbt-redshift
+, dbt-snowflake
+}:
+
+buildPythonPackage rec {
+  pname = "dbt";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    dbt-core
+    dbt-postgres
+    dbt-bigquery
+    dbt-redshift
+    dbt-snowflake
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  meta = with lib; {
+    description = "CLI tool for managing data transformation";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9f377f58584..5c4c17d4d40a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2115,6 +2115,18 @@ in {
 
   dbfread = callPackage ../development/python-modules/dbfread { };
 
+  dbt = callPackage ../development/python-modules/dbt { };
+
+  dbt-core = callPackage ../development/python-modules/dbt-core { };
+
+  dbt-postgres = callPackage ../development/python-modules/dbt-postgres { };
+
+  dbt-bigquery = callPackage ../development/python-modules/dbt-bigquery { };
+
+  dbt-redshift = callPackage ../development/python-modules/dbt-redshift { };
+
+  dbt-snowflake = callPackage ../development/python-modules/dbt-snowflake { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus {
