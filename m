From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.dbt: fix dependencies
Date: Sat, 20 Nov 2021 15:56:28 +0000
Message-ID: <146767.patch.7b9f174017eb@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/7b9f174017eb484123a28f9c779876cc17583253
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-bigquery/default.nix   |  4 +-
 .../python-modules/dbt-core/default.nix       | 41 +++++++++++++++++-
 .../python-modules/dbt-extractor/default.nix  | 28 +++++++++++++
 .../python-modules/dbt-postgres/default.nix   |  7 +++-
 .../python-modules/dbt-redshift/default.nix   |  2 +
 .../python-modules/dbt-snowflake/default.nix  |  4 +-
 .../python-modules/dbt/default.nix            |  9 ++--
 .../python-modules/mashumaro/default.nix      | 42 +++++++++++++++++++
 .../minimal-snowplow-tracker/default.nix      | 33 +++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 ++++-
 10 files changed, 165 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/dbt-extractor/default.nix
 create mode 100644 pkgs/development/python-modules/mashumaro/default.nix
 create mode 100644 pkgs/development/python-modules/minimal-snowplow-tracker/default.nix

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index 073b8473a99c..46d52d47cb21 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -2,12 +2,12 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
-, autopep8
 , protobuf
 , google-cloud-core
 , google-cloud-bigquery
 , google-api-core
 , googleapis-common-protos
+, dbt-core
 }:
 
 buildPythonPackage rec {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.7";
 
   propagatedBuildInputs = [
-    autopep8
+    dbt-core
     protobuf
     google-cloud-core
     google-cloud-bigquery
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 66995f328405..c87ed17d792a 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -2,6 +2,24 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
+, jinja2
+, agate
+, click
+, colorama
+, hologram
+, isodate
+, Logbook
+, mashumaro
+, minimal-snowplow-tracker
+, networkx
+, packaging
+, sqlparse
+, dbt-extractor
+, typing
+, werkzeug
+, requests
+, idna
+, cffi
 , autopep8
 }:
 
@@ -11,7 +29,28 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  propagatedBuildInputs = [ autopep8 ];
+  buildInputs = [ autopep8 ];
+
+  propagatedBuildInputs = [
+    jinja2
+    agate
+    click
+    colorama
+    hologram
+    isodate
+    Logbook
+    mashumaro
+    minimal-snowplow-tracker
+    networkx
+    packaging
+    sqlparse
+    dbt-extractor
+    typing
+    werkzeug
+    requests
+    idna
+    cffi
+  ];
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/dbt-extractor/default.nix b/pkgs/development/python-modules/dbt-extractor/default.nix
new file mode 100644
index 000000000000..bb77155e30ce
--- /dev/null
+++ b/pkgs/development/python-modules/dbt-extractor/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, autopep8
+}:
+
+buildPythonPackage rec {
+  pname = "dbt-extractor";
+  version = "0.4.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  buildInputs = [ autopep8 ];
+
+  meta = with lib; {
+    description = "Jinja processor utilities for dbt";
+    homepage = "https://getdbt.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index 5704b3f92f36..c92ecfc4f28f 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -2,6 +2,7 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
+, psycopg2
 , autopep8
 }:
 
@@ -11,13 +12,15 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  propagatedBuildInputs = [ autopep8 ];
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
   };
 
+  buildInputs = [ autopep8 ];
+
+  propagatedBuildInputs = [ psycopg2 ];
+
   meta = with lib; {
     description = "Postgres adpter plugin for dbt";
     homepage = "https://getdbt.com";
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index f025f6e57c1f..e7c4d7a803e3 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , pythonOlder
 , boto3
+, dbt-core
 , dbt-postgres
 }:
 
@@ -14,6 +15,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     boto3
+    dbt-core
     dbt-postgres
   ];
 
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 8479e40525b1..57a27043dc86 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -3,9 +3,9 @@
 , buildPythonPackage
 , pythonOlder
 , snowflake-connector-python
-, autopep8
 , requests
 , cryptography
+, dbt-core
 }:
 
 buildPythonPackage rec {
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.7";
 
   propagatedBuildInputs = [
-    autopep8
+    dbt-core
     snowflake-connector-python
     requests
     cryptography
diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
index faed204ca2d9..56abbc1df936 100644
--- a/pkgs/development/python-modules/dbt/default.nix
+++ b/pkgs/development/python-modules/dbt/default.nix
@@ -4,9 +4,7 @@
 , pythonOlder
 , dbt-core
 , dbt-postgres
-, dbt-bigquery
-, dbt-redshift
-, dbt-snowflake
+, autopep8
 }:
 
 buildPythonPackage rec {
@@ -15,12 +13,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
+  buildInputs = [ autopep8 ];
+
   propagatedBuildInputs = [
     dbt-core
     dbt-postgres
-    dbt-bigquery
-    dbt-redshift
-    dbt-snowflake
   ];
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
new file mode 100644
index 000000000000..59db34de4211
--- /dev/null
+++ b/pkgs/development/python-modules/mashumaro/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, dataclasses
+, msgpack
+, pyyaml
+, backports-datetime-fromisoformat
+, typing-extensions
+, autopep8
+, isPy36
+}:
+
+buildPythonPackage rec {
+  pname = "mashumaro";
+  version = "2.9";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  buildInputs = [ autopep8 ];
+
+  propagatedBuildInputs = [
+    msgpack
+    pyyaml
+    typing-extensions
+  ] ++ lib.optionals isPy36 [
+    dataclasses
+    backports-datetime-fromisoformat
+  ];
+
+  meta = with lib; {
+    description = "Fast serialization framework on top of dataclasses";
+    homepage = "https://github.com/Fatal1ty/mashumaro";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
new file mode 100644
index 000000000000..86fa809cb908
--- /dev/null
+++ b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, requests
+, pycontracts
+, six
+, autopep8
+}:
+
+buildPythonPackage rec {
+  pname = "minimal-snowplow-tracker";
+  version = "0.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
+  };
+
+  buildInputs = [ autopep8 ];
+
+  propagatedBuildInputs = [
+    requests
+    pycontracts
+    six
+  ];
+
+  meta = with lib; {
+    description = "Snowplow event tracker for Python";
+    homepage = "http://snowplowanalytics.com";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c4c17d4d40a..5849ff37b853 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2119,10 +2119,12 @@ in {
 
   dbt-core = callPackage ../development/python-modules/dbt-core { };
 
-  dbt-postgres = callPackage ../development/python-modules/dbt-postgres { };
-
   dbt-bigquery = callPackage ../development/python-modules/dbt-bigquery { };
 
+  dbt-extractor = callPackage ../development/python-modules/dbt-extractor { };
+
+  dbt-postgres = callPackage ../development/python-modules/dbt-postgres { };
+
   dbt-redshift = callPackage ../development/python-modules/dbt-redshift { };
 
   dbt-snowflake = callPackage ../development/python-modules/dbt-snowflake { };
@@ -5152,6 +5154,8 @@ in {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  mashumaro = callPackage ../development/python-modules/mashumaro { };
+
   mask-rcnn = callPackage ../development/python-modules/mask-rcnn { };
 
   mastodon-py = callPackage ../development/python-modules/mastodon-py { };
@@ -5303,6 +5307,8 @@ in {
 
   minikerberos = callPackage ../development/python-modules/minikerberos { };
 
+  minimal-snowplow-tracker = callPackage ../development/python-modules/minimal-snowplow-tracker { };
+
   minimock = callPackage ../development/python-modules/minimock { };
 
   mininet-python = (toPythonModule (pkgs.mininet.override {
