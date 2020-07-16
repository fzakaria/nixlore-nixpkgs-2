From: "Yi Xu" <yi.xu@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add kfp python package. Also adds strip-hints==0.19, and upgrades jsonschema from 2.6.0 -> 3.2.0
Date: Thu, 16 Jul 2020 23:22:52 +0000
Message-ID: <93310.patch.291fb68b95ca@nixpkgs.nixlore.dev>
In-Reply-To: <93310@nixpkgs.nixlore.dev>
References: <93310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93310/commits/291fb68b95ca3fb4184913a8344e1bcd78c6eb06
X-GitHub-Login: yixu34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kfp-server-api/default.nix | 19 +++++++++++
 .../python-modules/kfp/default.nix            | 32 +++++++++++++++++++
 .../python-modules/strip-hints/default.nix    | 17 ++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 4 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/kfp-server-api/default.nix
 create mode 100644 pkgs/development/python-modules/kfp/default.nix
 create mode 100644 pkgs/development/python-modules/strip-hints/default.nix

diff --git a/pkgs/development/python-modules/kfp-server-api/default.nix b/pkgs/development/python-modules/kfp-server-api/default.nix
new file mode 100644
index 000000000000..7fed9bfe91bf
--- /dev/null
+++ b/pkgs/development/python-modules/kfp-server-api/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi, six, urllib3, python-dateutil }:
+
+buildPythonPackage rec {
+  pname = "kfp-server-api";
+  version = "0.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0d1rm3azjhksh21ilifndlbkli4255w7flykyrsw317yswdg2cmn";
+  };
+
+  propagatedBuildInputs = [ six urllib3 python-dateutil ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/kubeflow/pipelines;
+    description = "Generated python client for the KF Pipelines server API";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/kfp/default.nix b/pkgs/development/python-modules/kfp/default.nix
new file mode 100644
index 000000000000..4776aa91d65b
--- /dev/null
+++ b/pkgs/development/python-modules/kfp/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, buildPythonPackage, fetchPypi, kfp-server-api, pyyaml, kubernetes, strip-hints, jsonschema
+, requests-toolbelt, cloudpickle, deprecated, click, tabulate, google_cloud_storage }:
+
+buildPythonPackage rec {
+  pname = "kfp";
+  version = "0.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dnlh156gcwai2q9vfda91dpcn07d6lwmayal8xvpnm4j4hdr1gy";
+  };
+
+  propagatedBuildInputs = [
+      kfp-server-api
+      pyyaml
+      kubernetes
+      strip-hints
+      jsonschema
+      requests-toolbelt
+      cloudpickle
+      deprecated
+      click
+      tabulate
+      google_cloud_storage
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/kubeflow/pipelines;
+    description = "KubeFlow Pipelines SDK";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/strip-hints/default.nix b/pkgs/development/python-modules/strip-hints/default.nix
new file mode 100644
index 000000000000..62e4d0c47a62
--- /dev/null
+++ b/pkgs/development/python-modules/strip-hints/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "strip-hints";
+  version = "0.1.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gxrk1pr3fd2fw8y4p9mw9vbqaj517f062anwfn2j18345d4n9gg";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/abarker/strip-hints;
+    description = "Function and command-line program to strip Python type hints.";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf3c2f23aabc..89b2bf4c727b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -908,6 +908,10 @@ in {
 
   labelbox = callPackage ../development/python-modules/labelbox { };
 
+  kfp = callPackage ../development/python-modules/kfp { };
+
+  kfp-server-api = callPackage ../development/python-modules/kfp-server-api { };
+
   lammps-cython = callPackage ../development/python-modules/lammps-cython {
     mpi = pkgs.openmpi;
   };
@@ -7338,6 +7342,8 @@ in {
 
   typed-ast = callPackage ../development/python-modules/typed-ast { };
 
+  strip-hints = callPackage ../development/python-modules/strip-hints { };
+
   stripe = callPackage ../development/python-modules/stripe { };
 
   strict-rfc3339 = callPackage ../development/python-modules/strict-rfc3339 { };
