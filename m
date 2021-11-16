From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.databricks-connect: Rewrite so we can split in major versions
Date: Tue, 16 Nov 2021 14:32:10 +0000
Message-ID: <146250.patch.c197b688557c@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250/commits/c197b688557c16a7a6959842e90f1a247707b10c
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../databricks-connect/default.nix            | 57 ++++++++++---------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index f0aa7a074c6d..3b1e97907bd2 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -1,37 +1,42 @@
 { lib, jdk8, buildPythonPackage, fetchPypi, six, py4j }:
+let
+  mkDatabricks = { version, sha256 }: buildPythonPackage rec {
+    pname = "databricks-connect";
+    inherit version;
 
-buildPythonPackage rec {
-  pname = "databricks-connect";
-  version = "9.1.2";
+    src = fetchPypi {
+      inherit pname version sha256;
+    };
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9672aae60b299de58a527f320df45769cadf436398e21f4ce73424a25badb7a7";
-  };
-
-  sourceRoot = ".";
+    sourceRoot = ".";
 
-  propagatedBuildInputs = [ py4j six jdk8 ];
+    propagatedBuildInputs = [ py4j six jdk8 ];
 
-  # requires network access
-  doCheck = false;
+    # requires network access
+    doCheck = false;
 
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace "py4j==0.10.9" "py4j"
-  '';
+    prePatch = ''
+      substituteInPlace setup.py \
+        --replace "py4j==0.10.9" "py4j"
+    '';
 
-  preFixup = ''
-    substituteInPlace "$out/bin/find-spark-home" \
-      --replace find_spark_home.py .find_spark_home.py-wrapped
-  '';
+    preFixup = ''
+      substituteInPlace "$out/bin/find-spark-home" \
+        --replace find_spark_home.py .find_spark_home.py-wrapped
+    '';
 
-  pythonImportsCheck = [ "pyspark" "six" "py4j" ];
+    pythonImportsCheck = [ "pyspark" "six" "py4j" ];
 
-  meta = with lib; {
-    description = "Client for connecting to remote Databricks clusters";
-    homepage = "https://pypi.org/project/databricks-connect";
-    license = licenses.databricks;
-    maintainers = with maintainers; [ kfollesdal ];
+    meta = with lib; {
+      description = "Client for connecting to remote Databricks clusters";
+      homepage = "https://pypi.org/project/databricks-connect";
+      license = licenses.databricks;
+      maintainers = with maintainers; [ kfollesdal ];
+    };
+  };
+in {
+  databricks-connect_9 = mkDatabricks {
+    version = "9.1.2";
+    sha256 = "9672aae60b299de58a527f320df45769cadf436398e21f4ce73424a25badb7a7";
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7b7e9017fac..d89d5a14a808 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1908,7 +1908,7 @@ in {
 
   databricks-cli = callPackage ../development/python-modules/databricks-cli { };
 
-  databricks-connect = callPackage ../development/python-modules/databricks-connect { };
+  databricks-connect = (callPackage ../development/python-modules/databricks-connect { }).databricks-connect_9;
 
   dataclasses = callPackage ../development/python-modules/dataclasses { };
 
