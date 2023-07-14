From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python310Packages.jaraco-classes: rename from jaraco_classes
Date: Fri, 14 Jul 2023 22:40:51 +0000
Message-ID: <243549.patch.497eedf79696@nixpkgs.nixlore.dev>
In-Reply-To: <243549@nixpkgs.nixlore.dev>
References: <243549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243549/commits/497eedf79696814d3f02fa0b6899d7682a003dc4
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaraco-abode/default.nix   |  4 +--
 .../python-modules/jaraco-classes/default.nix | 34 +++++++++++++++++++
 .../python-modules/jaraco_classes/default.nix | 34 -------------------
 .../jaraco_collections/default.nix            |  4 +--
 .../python-modules/keyring/default.nix        |  4 +--
 pkgs/top-level/python-aliases.nix             |  3 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 43 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/python-modules/jaraco-classes/default.nix
 delete mode 100644 pkgs/development/python-modules/jaraco_classes/default.nix

diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index eda1bd94c65c..b00d249d6a39 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -5,7 +5,7 @@
 , fetchFromGitHub
 , fetchPypi
 , importlib-resources
-, jaraco_classes
+, jaraco-classes
 , jaraco_collections
 , jaraco_itertools
 , jaraco-context
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     requests-toolbelt
     jaraco_collections
     jaraco-context
-    jaraco_classes
+    jaraco-classes
     jaraco-net
     more-itertools
     importlib-resources
diff --git a/pkgs/development/python-modules/jaraco-classes/default.nix b/pkgs/development/python-modules/jaraco-classes/default.nix
new file mode 100644
index 000000000000..8c9b32fb11ee
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-classes/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchFromGitHub, isPy27
+, setuptools-scm
+, more-itertools
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "jaraco-classes";
+  version = "3.1.1";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "jaraco";
+    repo = "jaraco.classes";
+    rev = "v${version}";
+    sha256 = "0wzrcsxi9gb65inayg0drm08iaw37jm1lqxhz3860i6pwjh503pr";
+  };
+
+  pythonNamespaces = [ "jaraco" ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ more-itertools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Utility functions for Python class constructs";
+    homepage = "https://github.com/jaraco/jaraco.classes";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/jaraco_classes/default.nix b/pkgs/development/python-modules/jaraco_classes/default.nix
deleted file mode 100644
index 5fd16f1f505a..000000000000
--- a/pkgs/development/python-modules/jaraco_classes/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy27
-, setuptools-scm
-, more-itertools
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "jaraco.classes";
-  version = "3.1.1";
-  disabled = isPy27;
-
-  src = fetchFromGitHub {
-    owner = "jaraco";
-    repo = "jaraco.classes";
-    rev = "v${version}";
-    sha256 = "0wzrcsxi9gb65inayg0drm08iaw37jm1lqxhz3860i6pwjh503pr";
-  };
-
-  pythonNamespaces = [ "jaraco" ];
-
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ more-itertools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "Utility functions for Python class constructs";
-    homepage = "https://github.com/jaraco/jaraco.classes";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/jaraco_collections/default.nix b/pkgs/development/python-modules/jaraco_collections/default.nix
index 32b2a974d3bd..05cae411dc0f 100644
--- a/pkgs/development/python-modules/jaraco_collections/default.nix
+++ b/pkgs/development/python-modules/jaraco_collections/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , setuptools
 , setuptools-scm
-, jaraco_classes
+, jaraco-classes
 , jaraco_text
 }:
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   propagatedBuildInputs = [
-    jaraco_classes
+    jaraco-classes
     jaraco_text
   ];
 
diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index f0989d493d9e..c729e1da5362 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -6,7 +6,7 @@
 , setuptools-scm
 , importlib-metadata
 , dbus-python
-, jaraco_classes
+, jaraco-classes
 , jeepney
 , secretstorage
 , pytestCheckHook
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    jaraco_classes
+    jaraco-classes
   ] ++ lib.optionals stdenv.isLinux [
     jeepney
     secretstorage
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e6cd378e4be7..4ccb830c46de 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -154,7 +154,8 @@ mapAliases ({
   intreehook =  throw "intreehooks has been removed because it is obsolete as a backend-path key was added to PEP 517"; # added 2023-04-11
   ipaddress = throw "ipaddress has been removed because it is no longer required since python 2.7."; # added 2022-05-30
   influxgraph = throw "influxgraph has been removed because it is no longer maintained"; # added 2022-07-10
-  itanium_demangler = itanium-demangler; # added 2022-1017
+  itanium_demangler = itanium-demangler; # added 2022-10-17
+  jaraco_classes = jaraco-classes; # added 2023-07-14
   JayDeBeApi = jaydebeapi; # added 2023-02-19
   jinja2_time = jinja2-time; # added 2022-11-07
   JPype1 = jpype1; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a94ab6135041..ddfe4e81eb6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5205,7 +5205,7 @@ self: super: with self; {
 
   jaraco-abode = callPackage ../development/python-modules/jaraco-abode { };
 
-  jaraco_classes = callPackage ../development/python-modules/jaraco_classes { };
+  jaraco-classes = callPackage ../development/python-modules/jaraco-classes { };
 
   jaraco_collections = callPackage ../development/python-modules/jaraco_collections { };
 
