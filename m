From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:38:15 +0000
Message-ID: <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
In-Reply-To: <163709@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709/commits/2f47c9b23db519301d28947a1a1c817cdd0938e3
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbx/default.nix            | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbx/default.nix

diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
new file mode 100644
index 000000000000..e6e31ecc0a01
--- /dev/null
+++ b/pkgs/development/python-modules/dbx/default.nix
@@ -0,0 +1,58 @@
+{ buildPythonPackage
+, fetchPypi
+, databricks-cli
+, scipy
+, pathpy
+, tqdm
+, mlflow
+, azure-identity
+, ruamel_yaml
+, emoji
+, cookiecutter
+, retry
+, azure-mgmt-datafactory
+, azure-mgmt-subscription
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "dbx";
+  version = "0.4.1";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    sha256 = "PzLxks8DPVXKF63S10+/9+gqxnXd1MTlDIimKPJq12M=";
+  };
+
+  propagatedBuildInputs = [
+    databricks-cli
+    scipy
+    pathpy
+    tqdm
+    mlflow
+    azure-identity
+    ruamel_yaml
+    emoji
+    cookiecutter
+    retry
+    azure-mgmt-datafactory
+    azure-mgmt-subscription
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/databrickslabs/dbx";
+    description = "CLI tool for advanced Databricks jobs management";
+    license = {
+      fullName = "DataBricks eXtensions aka dbx License";
+      url = "https://github.com/databrickslabs/dbx/blob/743b579a4ac44531f764c6e522dbe5a81a7dc0e4/LICENSE";
+      free = false;
+      redistributable = false;
+    };
+    maintainers = with maintainers; [ GuillaumeDesforges ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c6832ae0547..99891bf2b951 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4684,6 +4684,8 @@ with pkgs;
 
   dbench = callPackage ../development/tools/misc/dbench { };
 
+  dbx = python3.pkgs.dbx;
+
   dclxvi = callPackage ../development/libraries/dclxvi { };
 
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 621c8bd4a2c8..847ebc1531a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2080,6 +2080,8 @@ in {
 
   dbutils = callPackage ../development/python-modules/dbutils { };
 
+  dbx = callPackage ../development/python-modules/dbx { };
+
   dcmstack = callPackage ../development/python-modules/dcmstack { };
 
   ddt = callPackage ../development/python-modules/ddt { };
