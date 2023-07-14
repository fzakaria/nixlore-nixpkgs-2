From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python310Packages.jaraco-stream: rename from jaraco_stream
Date: Fri, 14 Jul 2023 22:40:57 +0000
Message-ID: <243549.patch.0811561af67b@nixpkgs.nixlore.dev>
In-Reply-To: <243549@nixpkgs.nixlore.dev>
References: <243549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243549/commits/0811561af67bdef7b932f6f8868cda8361dd4266
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/irc/default.nix |  4 ++--
 .../python-modules/jaraco-stream/default.nix   | 18 ++++++++++++++++++
 .../python-modules/jaraco_stream/default.nix   | 17 -----------------
 pkgs/top-level/python-aliases.nix              |  1 +
 pkgs/top-level/python-packages.nix             |  2 +-
 5 files changed, 22 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/jaraco-stream/default.nix
 delete mode 100644 pkgs/development/python-modules/jaraco_stream/default.nix

diff --git a/pkgs/development/python-modules/irc/default.nix b/pkgs/development/python-modules/irc/default.nix
index 770c1904aaea..e252987e3fb0 100644
--- a/pkgs/development/python-modules/irc/default.nix
+++ b/pkgs/development/python-modules/irc/default.nix
@@ -5,7 +5,7 @@
 , six
 , jaraco-logging
 , jaraco-text
-, jaraco_stream
+, jaraco-stream
 , pytz
 , jaraco-itertools
 , setuptools-scm
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     importlib-metadata
     jaraco-logging
     jaraco-text
-    jaraco_stream
+    jaraco-stream
     pytz
     jaraco-itertools
     jaraco-collections
diff --git a/pkgs/development/python-modules/jaraco-stream/default.nix b/pkgs/development/python-modules/jaraco-stream/default.nix
new file mode 100644
index 000000000000..b7befef92757
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-stream/default.nix
@@ -0,0 +1,18 @@
+{ buildPythonPackage, fetchPypi, setuptools-scm, six }:
+
+buildPythonPackage rec {
+  pname = "jaraco-stream";
+  version = "3.0.3";
+
+  src = fetchPypi {
+    pname = "jaraco.stream";
+    inherit version;
+    sha256 = "3af4b0441090ee65bd6dde930d29f93f50c4a2fe6048e2a9d288285f5e4dc441";
+  };
+
+  pythonNamespaces = [ "jaraco" ];
+
+  doCheck = false;
+  buildInputs = [ setuptools-scm ];
+  propagatedBuildInputs = [ six ];
+}
diff --git a/pkgs/development/python-modules/jaraco_stream/default.nix b/pkgs/development/python-modules/jaraco_stream/default.nix
deleted file mode 100644
index 48a5085f7928..000000000000
--- a/pkgs/development/python-modules/jaraco_stream/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ buildPythonPackage, fetchPypi, setuptools-scm, six }:
-
-buildPythonPackage rec {
-  pname = "jaraco.stream";
-  version = "3.0.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3af4b0441090ee65bd6dde930d29f93f50c4a2fe6048e2a9d288285f5e4dc441";
-  };
-
-  pythonNamespaces = [ "jaraco" ];
-
-  doCheck = false;
-  buildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ six ];
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9df080958f8d..8aa2b0d21b7b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -161,6 +161,7 @@ mapAliases ({
   jaraco_itertools = jaraco-itertools; # added 2023-07-14
   jaraco_logging = jaraco-logging; # added 2023-07-14
   jaraco_text = jaraco-text; # added 2023-07-14
+  jaraco_stream = jaraco-stream; # added 2023-07-14
   JayDeBeApi = jaydebeapi; # added 2023-02-19
   jinja2_time = jinja2-time; # added 2022-11-07
   JPype1 = jpype1; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 638c7f38f4e7..0c128fbdff12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5221,7 +5221,7 @@ self: super: with self; {
 
   jaraco-net = callPackage ../development/python-modules/jaraco-net { };
 
-  jaraco_stream = callPackage ../development/python-modules/jaraco_stream { };
+  jaraco-stream = callPackage ../development/python-modules/jaraco-stream { };
 
   jaraco-test = callPackage ../development/python-modules/jaraco-test { };
 
