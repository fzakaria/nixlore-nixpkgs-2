From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python310Packages.jpype1: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:28 +0000
Message-ID: <219173.patch.5b1bb7e42ac0@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/5b1bb7e42ac0746c277661f04096917693676d3f
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/eddy/default.nix   |  2 +-
 .../python-modules/JPype1/default.nix         | 44 ------------------
 .../python-modules/JayDeBeApi/default.nix     |  4 +-
 .../python-modules/jpype1/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 50 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/JPype1/default.nix
 create mode 100644 pkgs/development/python-modules/jpype1/default.nix

diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
index 6b8f465a1061..58b8777bb223 100644
--- a/pkgs/applications/graphics/eddy/default.nix
+++ b/pkgs/applications/graphics/eddy/default.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     wrapQtAppsHook
     python3Packages.setuptools
     python3Packages.rfc3987
-    python3Packages.JPype1
+    python3Packages.jpype1
     python3Packages.pyqt5
   ];
 
diff --git a/pkgs/development/python-modules/JPype1/default.nix b/pkgs/development/python-modules/JPype1/default.nix
deleted file mode 100644
index f26473f0a905..000000000000
--- a/pkgs/development/python-modules/JPype1/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy27
-, packaging
-, pythonOlder
-, typing-extensions
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "JPype1";
-  version = "1.4.1";
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-3I7oVAc0dK15rhaNkML2iThU9Yk2z6GPNYfK2uDTaW0=";
-  };
-
-  propagatedBuildInputs = [
-    packaging
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    typing-extensions
-  ];
-
-  nativeCheckInputs = [
-    pytest
-  ];
-
-  # required openjdk (easy) but then there were some class path issues
-  # when running the tests
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/originell/jpype/";
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode
-    ];
-    license = licenses.asl20;
-    description = "A Python to Java bridge";
-  };
-}
diff --git a/pkgs/development/python-modules/JayDeBeApi/default.nix b/pkgs/development/python-modules/JayDeBeApi/default.nix
index 0263b4b752d4..87ec93cc2946 100644
--- a/pkgs/development/python-modules/JayDeBeApi/default.nix
+++ b/pkgs/development/python-modules/JayDeBeApi/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, JPype1
+, jpype1
 }:
 
 buildPythonPackage rec {
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    JPype1
+    jpype1
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/jpype1/default.nix b/pkgs/development/python-modules/jpype1/default.nix
new file mode 100644
index 000000000000..0093afbb5829
--- /dev/null
+++ b/pkgs/development/python-modules/jpype1/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, packaging
+, pythonOlder
+, typing-extensions
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "jpype1";
+  version = "1.4.1";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    pname = "JPype1";
+    inherit version;
+    sha256 = "sha256-3I7oVAc0dK15rhaNkML2iThU9Yk2z6GPNYfK2uDTaW0=";
+  };
+
+  propagatedBuildInputs = [
+    packaging
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  # required openjdk (easy) but then there were some class path issues
+  # when running the tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/originell/jpype/";
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    license = licenses.asl20;
+    description = "A Python to Java bridge";
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b1c6a049c516..dca422e3d216 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -123,6 +123,7 @@ mapAliases ({
   influxgraph = throw "influxgraph has been removed because it is no longer maintained"; # added 2022-07-10
   itanium_demangler = itanium-demangler; # added 2022-1017
   jinja2_time = jinja2-time; # added 2022-11-07
+  JPype1 = jpype1; # added 2023-02-19
   jupyter_client = jupyter-client; # added 2021-10-15
   jupyter_core = jupyter-core; # added 2023-01-05
   jupyter_server = jupyter-server; # added 2023-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcf226fb1e42..e0b5e1110478 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4934,7 +4934,7 @@ self: super: with self; {
 
   jpylyzer = callPackage ../development/python-modules/jpylyzer { };
 
-  JPype1 = callPackage ../development/python-modules/JPype1 { };
+  jpype1 = callPackage ../development/python-modules/jpype1 { };
 
   jq = callPackage ../development/python-modules/jq {
     inherit (pkgs) jq;
