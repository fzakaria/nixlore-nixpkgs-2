From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.mkdocs: 1.3.0 -> 1.4.2
Date: Tue, 29 Nov 2022 12:49:08 +0000
Message-ID: <203592.patch.30832a35e45e@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/30832a35e45ef584145ecd812e1aef1e602b2ba2
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 pkgs/development/python-modules/mkdocs/default.nix | 14 ++++++++++++--
 .../mkdocs/mkdocs-markdown-bump.patch              | 13 +++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs/mkdocs-markdown-bump.patch

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index 0fb61bd8a599..f33551e6ba3b 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -4,6 +4,8 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, hatchling
+, setuptools
   # runtime deps
 , click
 , ghp-import
@@ -23,16 +25,24 @@
 
 buildPythonPackage rec {
   pname = "mkdocs";
-  version = "1.3.0";
+  version = "1.4.2";
   disabled = pythonOlder "3.6";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-S4xkr3jS5GvkMu8JnEGfqhmkxy3FtZZb7Rbuniltudg=";
+    sha256 = "sha256-/NxiKbCd2acYcNe5ww3voM9SGVE2IDqknngqApkDbNs=";
   };
 
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+  ];
+
+  patches = [ ./mkdocs-markdown-bump.patch ];
+
   propagatedBuildInputs = [
     click
     jinja2
diff --git a/pkgs/development/python-modules/mkdocs/mkdocs-markdown-bump.patch b/pkgs/development/python-modules/mkdocs/mkdocs-markdown-bump.patch
new file mode 100644
index 000000000000..b03ddab0bf60
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs/mkdocs-markdown-bump.patch
@@ -0,0 +1,13 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 9c32c94..4209fe8 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -35,7 +35,7 @@ requires-python = ">=3.7"
+ dependencies = [
+     "click >=7.0",
+     "Jinja2 >=2.11.1",
+-    "Markdown >=3.2.1, <3.4",
++    "Markdown >=3.2.1, <=3.4.1",
+     "PyYAML >=5.1",
+     "watchdog >=2.0",
+     "ghp-import >=1.0",
