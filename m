From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python310Packages.jaraco-logging: rename from jaraco_logging
Date: Fri, 14 Jul 2023 22:40:56 +0000
Message-ID: <243549.patch.00a63233caeb@nixpkgs.nixlore.dev>
In-Reply-To: <243549@nixpkgs.nixlore.dev>
References: <243549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243549/commits/00a63233caeb7019d9513c64a65b2200b13fde80
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/irc/default.nix            |  4 +-
 .../python-modules/jaraco-logging/default.nix | 44 +++++++++++++++++++
 .../python-modules/jaraco-net/default.nix     |  4 +-
 .../python-modules/jaraco_logging/default.nix | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 50 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/jaraco-logging/default.nix
 delete mode 100644 pkgs/development/python-modules/jaraco_logging/default.nix

diff --git a/pkgs/development/python-modules/irc/default.nix b/pkgs/development/python-modules/irc/default.nix
index e262d0226b3f..770c1904aaea 100644
--- a/pkgs/development/python-modules/irc/default.nix
+++ b/pkgs/development/python-modules/irc/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , isPy3k
 , six
-, jaraco_logging
+, jaraco-logging
 , jaraco-text
 , jaraco_stream
 , pytz
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     six
     importlib-metadata
-    jaraco_logging
+    jaraco-logging
     jaraco-text
     jaraco_stream
     pytz
diff --git a/pkgs/development/python-modules/jaraco-logging/default.nix b/pkgs/development/python-modules/jaraco-logging/default.nix
new file mode 100644
index 000000000000..e6cd8e253dd8
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-logging/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, setuptools-scm
+, tempora
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "jaraco-logging";
+  version = "3.1.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "jaraco.logging";
+    inherit version;
+    hash = "sha256-k6cLizdnd5rWx7Vu6YV5ztd7afFqu8rnSfYsLFnmeTE=";
+  };
+
+  pythonNamespaces = [ "jaraco" ];
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    tempora
+    six
+  ];
+
+  # test no longer packaged with pypi
+  doCheck = false;
+
+  pythonImportsCheck = [ "jaraco.logging" ];
+
+  meta = with lib; {
+    description = "Support for Python logging facility";
+    homepage = "https://github.com/jaraco/jaraco.logging";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/jaraco-net/default.nix b/pkgs/development/python-modules/jaraco-net/default.nix
index e411e84ee146..565395d84023 100644
--- a/pkgs/development/python-modules/jaraco-net/default.nix
+++ b/pkgs/development/python-modules/jaraco-net/default.nix
@@ -12,7 +12,7 @@
 , requests
 , feedparser
 , jaraco-text
-, jaraco_logging
+, jaraco-logging
 , jaraco-email
 , jaraco-functools
 , jaraco-collections
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     requests
     feedparser
     jaraco-text
-    jaraco_logging
+    jaraco-logging
     jaraco-email
     jaraco-functools
     jaraco-collections
diff --git a/pkgs/development/python-modules/jaraco_logging/default.nix b/pkgs/development/python-modules/jaraco_logging/default.nix
deleted file mode 100644
index e6cd8e253dd8..000000000000
--- a/pkgs/development/python-modules/jaraco_logging/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, setuptools-scm
-, tempora
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "jaraco-logging";
-  version = "3.1.2";
-  format = "pyproject";
-
-  src = fetchPypi {
-    pname = "jaraco.logging";
-    inherit version;
-    hash = "sha256-k6cLizdnd5rWx7Vu6YV5ztd7afFqu8rnSfYsLFnmeTE=";
-  };
-
-  pythonNamespaces = [ "jaraco" ];
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = [
-    tempora
-    six
-  ];
-
-  # test no longer packaged with pypi
-  doCheck = false;
-
-  pythonImportsCheck = [ "jaraco.logging" ];
-
-  meta = with lib; {
-    description = "Support for Python logging facility";
-    homepage = "https://github.com/jaraco/jaraco.logging";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 76706f0755cd..9df080958f8d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -159,6 +159,7 @@ mapAliases ({
   jaraco_collections = jaraco-collections; # added 2023-07-14
   jaraco_functools = jaraco-functools; # added 2023-07-14
   jaraco_itertools = jaraco-itertools; # added 2023-07-14
+  jaraco_logging = jaraco-logging; # added 2023-07-14
   jaraco_text = jaraco-text; # added 2023-07-14
   JayDeBeApi = jaydebeapi; # added 2023-02-19
   jinja2_time = jinja2-time; # added 2022-11-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90995a380c31..638c7f38f4e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5217,7 +5217,7 @@ self: super: with self; {
 
   jaraco-itertools = callPackage ../development/python-modules/jaraco-itertools { };
 
-  jaraco_logging = callPackage ../development/python-modules/jaraco_logging { };
+  jaraco-logging = callPackage ../development/python-modules/jaraco-logging { };
 
   jaraco-net = callPackage ../development/python-modules/jaraco-net { };
 
