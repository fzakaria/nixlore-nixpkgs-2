From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.diagrams: remove black dependency
Date: Tue, 28 Jun 2022 15:52:14 +0000
Message-ID: <179455.patch.68aba2a58352@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455/commits/68aba2a58352ba86d01bd939b85b39053d1f1040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diagrams/default.nix       |  4 ++--
 .../diagrams/remove-black-requirement.patch   | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/diagrams/remove-black-requirement.patch

diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
index 5708a17d6f0e..4c00657df14c 100644
--- a/pkgs/development/python-modules/diagrams/default.nix
+++ b/pkgs/development/python-modules/diagrams/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, black
 , jinja2
 , poetry-core
 , round
@@ -38,13 +37,14 @@ buildPythonPackage rec {
   patches = [
     # The build-system section is missing
     ./build_poetry.patch
+    ./remove-black-requirement.patch
   ];
 
   checkInputs = [ pytestCheckHook ];
 
   # Despite living in 'tool.poetry.dependencies',
   # these are only used at build time to process the image resource files
-  nativeBuildInputs = [ black inkscape imagemagick jinja2 poetry-core round ];
+  nativeBuildInputs = [ inkscape imagemagick jinja2 poetry-core round ];
 
   propagatedBuildInputs = [ graphviz ];
 
diff --git a/pkgs/development/python-modules/diagrams/remove-black-requirement.patch b/pkgs/development/python-modules/diagrams/remove-black-requirement.patch
new file mode 100644
index 000000000000..dcf9b4d2ad11
--- /dev/null
+++ b/pkgs/development/python-modules/diagrams/remove-black-requirement.patch
@@ -0,0 +1,24 @@
+diff --git a/autogen.sh b/autogen.sh
+index acbcacb..1f60b83 100755
+--- a/autogen.sh
++++ b/autogen.sh
+@@ -21,11 +21,6 @@
+   exit 1
+ fi
+ 
+-if ! [ -x "$(command -v black)" ]; then
+-  echo 'black is not installed'
+-  exit 1
+-fi
+-
+ # preprocess the resources
+ for pvd in "${providers[@]}"; do
+   # convert the svg to png for azure provider
+@@ -55,7 +50,3 @@
+ # Generate doc for custom module
+ echo "generating the docs for custom"
+ python -m scripts.generate "custom"
+-
+-# run black
+-echo "linting the all the diagram modules"
+-black "$app_root_dir"/**/*.py
