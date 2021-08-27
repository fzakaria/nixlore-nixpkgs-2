From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remarshal: use toPythonApplication
Date: Fri, 27 Aug 2021 11:17:13 +0000
Message-ID: <135897.patch.0f486f599c6e@nixpkgs.nixlore.dev>
In-Reply-To: <135897@nixpkgs.nixlore.dev>
References: <135897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135897/commits/0f486f599c6e279d0664b02dba1c862671426e41
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/remarshal/default.nix      | 29 +++++++++++++++++++
 pkgs/development/tools/remarshal/default.nix  | 22 --------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 32 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/python-modules/remarshal/default.nix
 delete mode 100644 pkgs/development/tools/remarshal/default.nix

diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
new file mode 100644
index 000000000000..3a3580488957
--- /dev/null
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonApplication, fetchPypi
+
+, cbor2
+, python-dateutil
+, pyyaml
+, tomlkit
+, u-msgpack-python
+}:
+
+buildPythonApplication rec {
+  pname = "remarshal";
+  version = "0.14.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16425aa1575a271dd3705d812b06276eeedc3ac557e7fd28e06822ad14cd0667";
+  };
+
+  propagatedBuildInputs = [
+    pyyaml cbor2 python-dateutil tomlkit u-msgpack-python
+  ];
+
+  meta = with lib; {
+    description = "Convert between TOML, YAML and JSON";
+    license = licenses.mit;
+    homepage = "https://github.com/dbohdan/remarshal";
+    maintainers = with maintainers; [ offline ];
+  };
+}
diff --git a/pkgs/development/tools/remarshal/default.nix b/pkgs/development/tools/remarshal/default.nix
deleted file mode 100644
index 67137fb1ed93..000000000000
--- a/pkgs/development/tools/remarshal/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, python3Packages }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "remarshal";
-  version = "0.14.0";
-
-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "16425aa1575a271dd3705d812b06276eeedc3ac557e7fd28e06822ad14cd0667";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    pyyaml cbor2 python-dateutil tomlkit u-msgpack-python
-  ];
-
-  meta = with lib; {
-    description = "Convert between TOML, YAML and JSON";
-    license = licenses.mit;
-    homepage = "https://github.com/dbohdan/remarshal";
-    maintainers = with maintainers; [ offline ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c67e1e90af0..05e576b72f00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8333,7 +8333,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  remarshal = callPackage ../development/tools/remarshal { };
+  remarshal = with python3Packages; toPythonApplication remarshal;
 
   rehex = callPackage ../applications/editors/rehex { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 428913333280..2680d3fa7ee7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7627,6 +7627,8 @@ in {
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
+  remarshal = callPackage ../development/python-modules/remarshal { };
+
   rencode = callPackage ../development/python-modules/rencode { };
 
   reparser = callPackage ../development/python-modules/reparser { };
