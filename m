From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.pushbullet-py: rename from pushbullet
Date: Sat, 15 Oct 2022 00:42:07 +0000
Message-ID: <196071.patch.407230b409c2@nixpkgs.nixlore.dev>
In-Reply-To: <196071@nixpkgs.nixlore.dev>
References: <196071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196071/commits/407230b409c2df7834cad21c4b29e3f433d42898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PEP503 name normalization.
---
 .../python-modules/pushbullet-py/default.nix  | 38 +++++++++++++++++++
 .../python-modules/pushbullet/default.nix     | 37 ------------------
 pkgs/tools/networking/urlwatch/default.nix    |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 41 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/python-modules/pushbullet-py/default.nix
 delete mode 100644 pkgs/development/python-modules/pushbullet/default.nix

diff --git a/pkgs/development/python-modules/pushbullet-py/default.nix b/pkgs/development/python-modules/pushbullet-py/default.nix
new file mode 100644
index 000000000000..3fff30cb6dd5
--- /dev/null
+++ b/pkgs/development/python-modules/pushbullet-py/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+, websocket-client
+, python-magic
+, cryptography
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pushbullet-py";
+  version = "0.12.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "917883e1af4a0c979ce46076b391e0243eb8fe0a81c086544bcfa10f53e5ae64";
+  };
+
+  propagatedBuildInputs = [ cryptography requests websocket-client python-magic ];
+
+  preCheck = ''
+    export PUSHBULLET_API_KEY=""
+  '';
+  checkInputs = [ pytestCheckHook ];
+  disabledTests = [
+    "test_auth_fail"
+    "test_auth_success"
+    "test_decryption"
+  ];
+
+  meta = with lib; {
+    description = "A simple python client for pushbullet.com";
+    homepage = "https://github.com/randomchars/pushbullet.py";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/pushbullet/default.nix b/pkgs/development/python-modules/pushbullet/default.nix
deleted file mode 100644
index e697683b9b84..000000000000
--- a/pkgs/development/python-modules/pushbullet/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, requests
-, websocket-client
-, python-magic
-, cryptography
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "pushbullet.py";
-  version = "0.12.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "917883e1af4a0c979ce46076b391e0243eb8fe0a81c086544bcfa10f53e5ae64";
-  };
-
-  propagatedBuildInputs = [ cryptography requests websocket-client python-magic ];
-
-  preCheck = ''
-    export PUSHBULLET_API_KEY=""
-  '';
-  checkInputs = [ pytestCheckHook ];
-  disabledTests = [
-    "test_auth_fail"
-    "test_auth_success"
-    "test_decryption"
-  ];
-
-  meta = with lib; {
-    description = "A simple python client for pushbullet.com";
-    homepage = "https://github.com/randomchars/pushbullet.py";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
index 472c699a3d8c..4142e2323ff7 100644
--- a/pkgs/tools/networking/urlwatch/default.nix
+++ b/pkgs/tools/networking/urlwatch/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     markdown2
     matrix-client
     minidb
-    pushbullet
+    pushbullet-py
     pycodestyle
     pyppeteer
     pyyaml
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e41b075ce710..931de0a01789 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -115,6 +115,7 @@ mapAliases ({
   prometheus_client = throw "'prometheus_client' has been renamed to/replaced by 'prometheus-client'"; # Converted to throw 2022-09-24
   prompt_toolkit = throw "'prompt_toolkit' has been renamed to/replaced by 'prompt-toolkit'"; # Converted to throw 2022-09-24
   pur = throw "pur has been renamed to pkgs.pur"; # added 2021-11-08
+  pushbullet = pushbullet-py;  # Added 2022-10-15
   pydrive = throw "pydrive is broken and deprecated and has been replaced with pydrive2."; # added 2022-06-01
   pyGtkGlade = throw "Glade support for pygtk has been removed"; # added 2022-01-15
   pycallgraph = throw "pycallgraph has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b49f7e43e1b0..8e5f3094f811 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7474,7 +7474,7 @@ in {
 
   push-receiver = callPackage ../development/python-modules/push-receiver { };
 
-  pushbullet = callPackage ../development/python-modules/pushbullet { };
+  pushbullet-py = callPackage ../development/python-modules/pushbullet-py { };
 
   pushover-complete = callPackage ../development/python-modules/pushover-complete { };
 
