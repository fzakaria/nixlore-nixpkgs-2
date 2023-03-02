From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python310Packages.jaydebapi: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:29 +0000
Message-ID: <219173.patch.ee9b576f25a6@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/ee9b576f25a6837683408fc7d6b0e085b5f69527
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/JayDeBeApi/default.nix     | 25 ------------------
 .../apache-airflow/providers.nix              |  2 +-
 .../python-modules/jaydebeapi/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 29 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/JayDeBeApi/default.nix
 create mode 100644 pkgs/development/python-modules/jaydebeapi/default.nix

diff --git a/pkgs/development/python-modules/JayDeBeApi/default.nix b/pkgs/development/python-modules/JayDeBeApi/default.nix
deleted file mode 100644
index 87ec93cc2946..000000000000
--- a/pkgs/development/python-modules/JayDeBeApi/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, jpype1
-}:
-
-buildPythonPackage rec {
-  pname = "JayDeBeApi";
-  version = "1.2.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f25e9307fbb5960cb035394c26e37731b64cc465b197c4344cee85ec450ab92f";
-  };
-
-  propagatedBuildInputs = [
-    jpype1
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/baztian/jaydebeapi";
-    license = licenses.lgpl2;
-    description = "Use JDBC database drivers from Python 2/3 or Jython with a DB-API";
-  };
-}
diff --git a/pkgs/development/python-modules/apache-airflow/providers.nix b/pkgs/development/python-modules/apache-airflow/providers.nix
index ca9d291c9173..62bc91d3cb5d 100644
--- a/pkgs/development/python-modules/apache-airflow/providers.nix
+++ b/pkgs/development/python-modules/apache-airflow/providers.nix
@@ -157,7 +157,7 @@
     imports = [ "airflow.providers.influxdb.hooks.influxdb" "airflow.providers.influxdb.operators.influxdb" ];
   };
   jdbc = {
-    deps = [ "JayDeBeApi" ];
+    deps = [ "jaydebeapi" ];
     imports = [ "airflow.providers.jdbc.hooks.jdbc" "airflow.providers.jdbc.operators.jdbc" ];
   };
   jenkins = {
diff --git a/pkgs/development/python-modules/jaydebeapi/default.nix b/pkgs/development/python-modules/jaydebeapi/default.nix
new file mode 100644
index 000000000000..378da83759b6
--- /dev/null
+++ b/pkgs/development/python-modules/jaydebeapi/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jpype1
+}:
+
+buildPythonPackage rec {
+  pname = "jaydebeapi";
+  version = "1.2.3";
+
+  src = fetchPypi {
+    pname = "JayDeBeApi";
+    inherit version;
+    sha256 = "f25e9307fbb5960cb035394c26e37731b64cc465b197c4344cee85ec450ab92f";
+  };
+
+  propagatedBuildInputs = [
+    jpype1
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/baztian/jaydebeapi";
+    license = licenses.lgpl2;
+    description = "Use JDBC database drivers from Python 2/3 or Jython with a DB-API";
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index dca422e3d216..16c18d12aa32 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -122,6 +122,7 @@ mapAliases ({
   ipaddress = throw "ipaddress has been removed because it is no longer required since python 2.7."; # added 2022-05-30
   influxgraph = throw "influxgraph has been removed because it is no longer maintained"; # added 2022-07-10
   itanium_demangler = itanium-demangler; # added 2022-1017
+  JayDeBeApi = jaydebeapi; # added 2023-02-19
   jinja2_time = jinja2-time; # added 2022-11-07
   JPype1 = jpype1; # added 2023-02-19
   jupyter_client = jupyter-client; # added 2021-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0b5e1110478..6bc45ddef859 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4876,7 +4876,7 @@ self: super: with self; {
 
   jaxopt = callPackage ../development/python-modules/jaxopt { };
 
-  JayDeBeApi = callPackage ../development/python-modules/JayDeBeApi { };
+  jaydebeapi = callPackage ../development/python-modules/jaydebeapi { };
 
   jc = callPackage ../development/python-modules/jc { };
 
