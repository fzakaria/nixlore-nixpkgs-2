From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] yq: 2.8.1 -> 2.10.0
Date: Fri, 19 Jun 2020 07:41:58 +0000
Message-ID: <91083.patch.6ad20ed2ddcb@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/6ad20ed2ddcb21930ef6ceb7e8367374ed92e55d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/yq/default.nix | 31 +++++++++++++++++++
 pkgs/development/tools/yq/default.nix         | 23 --------------
 pkgs/top-level/all-packages.nix               |  4 +--
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 34 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/yq/default.nix
 delete mode 100644 pkgs/development/tools/yq/default.nix

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
new file mode 100644
index 000000000000..a6fa4f2e3383
--- /dev/null
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonApplication, fetchPypi
+, pyyaml, xmltodict, jq
+, argcomplete
+}:
+
+buildPythonApplication rec {
+  pname = "yq";
+  version = "2.10.0";
+
+  propagatedBuildInputs = [
+    argcomplete
+    pyyaml
+    xmltodict
+    jq
+  ];
+
+  # ValueError: underlying buffer has been detached
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ims5q3kfykbyxdfwc3lsrhbcnpgdl56p5rfhpp8vhzi503jrbxb";
+  };
+
+  meta = with lib; {
+    description = "Command-line YAML processor - jq wrapper for YAML documents.";
+    homepage = "https://github.com/kislyuk/yq";
+    license = [ licenses.asl20 ];
+    maintainers = [ maintainers.womfoo ];
+  };
+}
diff --git a/pkgs/development/tools/yq/default.nix b/pkgs/development/tools/yq/default.nix
deleted file mode 100644
index c15fad015990..000000000000
--- a/pkgs/development/tools/yq/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildPythonApplication, fetchPypi, pyyaml, xmltodict, jq }:
-
-buildPythonApplication rec {
-  pname = "yq";
-  version = "2.8.1";
-
-  propagatedBuildInputs = [ pyyaml xmltodict jq ];
-
-  # ValueError: underlying buffer has been detached
-  doCheck = false;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "042p3s011635rbjax9wvwjdrb1kyzw38a6qn59b0j0k7krz6rlr4";
-  };
-
-  meta = with lib; {
-    description = "Command-line YAML processor - jq wrapper for YAML documents.";
-    homepage = "https://github.com/kislyuk/yq";
-    license = [ licenses.asl20 ];
-    maintainers = [ maintainers.womfoo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e2dd6ddabe1..2284f05c9894 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11191,9 +11191,7 @@ in
 
   yodl = callPackage ../development/tools/misc/yodl { };
 
-  yq = callPackage ../development/tools/yq {
-    inherit (python3Packages) buildPythonApplication fetchPypi pyyaml xmltodict;
-  };
+  yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
 
   yq-go = callPackage ../development/tools/yq-go { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db4f771cb925..c16ce981785f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7126,6 +7126,8 @@ in {
 
   yarl = callPackage ../development/python-modules/yarl { };
 
+  yq = callPackage ../development/python-modules/yq { };
+
   solo-python = disabledIf (! pythonAtLeast "3.6") (callPackage ../development/python-modules/solo-python { });
 
   suseapi = callPackage ../development/python-modules/suseapi { };
