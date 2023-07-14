From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python310Packages.jaraco-itertools: rename from jaraco_itertools
Date: Fri, 14 Jul 2023 22:40:55 +0000
Message-ID: <243549.patch.b84acafe03b6@nixpkgs.nixlore.dev>
In-Reply-To: <243549@nixpkgs.nixlore.dev>
References: <243549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243549/commits/b84acafe03b66e46d7e6893cf085a3e8e31d43cd
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/irc/default.nix            |  4 +--
 .../python-modules/jaraco-abode/default.nix   |  4 +--
 .../jaraco-itertools/default.nix              | 36 +++++++++++++++++++
 .../jaraco_itertools/default.nix              | 35 ------------------
 .../python-modules/zipp/default.nix           |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 44 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/python-modules/jaraco-itertools/default.nix
 delete mode 100644 pkgs/development/python-modules/jaraco_itertools/default.nix

diff --git a/pkgs/development/python-modules/irc/default.nix b/pkgs/development/python-modules/irc/default.nix
index cffb7ef875fd..e262d0226b3f 100644
--- a/pkgs/development/python-modules/irc/default.nix
+++ b/pkgs/development/python-modules/irc/default.nix
@@ -7,7 +7,7 @@
 , jaraco-text
 , jaraco_stream
 , pytz
-, jaraco_itertools
+, jaraco-itertools
 , setuptools-scm
 , jaraco-collections
 , importlib-metadata
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     jaraco-text
     jaraco_stream
     pytz
-    jaraco_itertools
+    jaraco-itertools
     jaraco-collections
   ];
 
diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 3b8ff1dab687..cbd739d5a955 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -7,7 +7,7 @@
 , importlib-resources
 , jaraco-classes
 , jaraco-collections
-, jaraco_itertools
+, jaraco-itertools
 , jaraco-context
 , jaraco-net
 , keyring
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     importlib-resources
     bx-py-utils
     platformdirs
-    jaraco_itertools
+    jaraco-itertools
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/jaraco-itertools/default.nix b/pkgs/development/python-modules/jaraco-itertools/default.nix
new file mode 100644
index 000000000000..906733508c25
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-itertools/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools-scm
+, inflect, more-itertools, six, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "jaraco-itertools";
+  version = "6.2.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "jaraco.itertools";
+    inherit version;
+    hash = "sha256-YJjts3xrgCPzeU1CWIoTv3WyygK0D/l5XIRry+DBtGw=";
+  };
+
+  pythonNamespaces = [ "jaraco" ];
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ inflect more-itertools six ];
+  nativeCheckInputs = [ pytest ];
+
+  # tests no longer available through pypi
+  doCheck = false;
+  checkPhase = ''
+    pytest
+  '';
+
+  pythonImportsCheck = [ "jaraco.itertools" ];
+
+  meta = with lib; {
+    description = "Tools for working with iterables";
+    homepage = "https://github.com/jaraco/jaraco.itertools";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/jaraco_itertools/default.nix b/pkgs/development/python-modules/jaraco_itertools/default.nix
deleted file mode 100644
index fa652a5355f1..000000000000
--- a/pkgs/development/python-modules/jaraco_itertools/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, setuptools-scm
-, inflect, more-itertools, six, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "jaraco.itertools";
-  version = "6.2.1";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YJjts3xrgCPzeU1CWIoTv3WyygK0D/l5XIRry+DBtGw=";
-  };
-
-  pythonNamespaces = [ "jaraco" ];
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ inflect more-itertools six ];
-  nativeCheckInputs = [ pytest ];
-
-  # tests no longer available through pypi
-  doCheck = false;
-  checkPhase = ''
-    pytest
-  '';
-
-  pythonImportsCheck = [ "jaraco.itertools" ];
-
-  meta = with lib; {
-    description = "Tools for working with iterables";
-    homepage = "https://github.com/jaraco/jaraco.itertools";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/zipp/default.nix b/pkgs/development/python-modules/zipp/default.nix
index e2a9add8af37..c2d943809ebd 100644
--- a/pkgs/development/python-modules/zipp/default.nix
+++ b/pkgs/development/python-modules/zipp/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , func-timeout
-, jaraco_itertools
+, jaraco-itertools
 , pythonOlder
 , setuptools-scm
 }:
@@ -28,7 +28,7 @@ let zipp = buildPythonPackage rec {
 
   nativeCheckInputs = [
     func-timeout
-    jaraco_itertools
+    jaraco-itertools
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 101ba92c045c..76706f0755cd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -158,6 +158,7 @@ mapAliases ({
   jaraco_classes = jaraco-classes; # added 2023-07-14
   jaraco_collections = jaraco-collections; # added 2023-07-14
   jaraco_functools = jaraco-functools; # added 2023-07-14
+  jaraco_itertools = jaraco-itertools; # added 2023-07-14
   jaraco_text = jaraco-text; # added 2023-07-14
   JayDeBeApi = jaydebeapi; # added 2023-02-19
   jinja2_time = jinja2-time; # added 2022-11-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c087e3a9bf9d..90995a380c31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5215,7 +5215,7 @@ self: super: with self; {
 
   jaraco-functools = callPackage ../development/python-modules/jaraco-functools { };
 
-  jaraco_itertools = callPackage ../development/python-modules/jaraco_itertools { };
+  jaraco-itertools = callPackage ../development/python-modules/jaraco-itertools { };
 
   jaraco_logging = callPackage ../development/python-modules/jaraco_logging { };
 
