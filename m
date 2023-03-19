From: "jupblb" <jupblb@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandoc: init at 2.4 (#1)
Date: Sun, 19 Mar 2023 17:37:26 +0000
Message-ID: <222053.patch.efaace431d3d@nixpkgs.nixlore.dev>
In-Reply-To: <222053@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053/commits/efaace431d3dc07eb0f1fd92e68aff588e2880d4
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tyler Langlois <tylerjl@users.noreply.github.com>
---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pandoc/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandoc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea268847edf1..a0c02a3587cf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12181,6 +12181,12 @@
     githubId = 2469618;
     name = "Junji Hashimoto";
   };
+  jupblb = {
+    email = "nixpkgs@kielbowi.cz";
+    github = "jupblb";
+    githubId = 3370617;
+    name = "Michal Kielbowicz";
+  };
   jurraca = {
     email = "julienu@pm.me";
     github = "jurraca";
diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
new file mode 100644
index 000000000000..381d8944b6d0
--- /dev/null
+++ b/pkgs/development/python-modules/pandoc/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  plumbum,
+  ply,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pandoc";
+  version = "2.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pandoc";
+    hash = "sha256-7NH4y7f0GAxrXbShenwadN9RmZX18Ybvgc5yqcvQ3Zo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    plumbum
+    ply
+  ];
+
+  pythonImportsCheck = [ "pandoc" ];
+
+  meta = {
+    description = "Library Pandoc's data model for markdown documents";
+    homepage = "https://boisgera.github.io/pandoc/";
+    changelog = "https://github.com/boisgera/pandoc/blob/v${version}/mkdocs/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jupblb
+      tylerjl
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 319446954554..88e49ff83869 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10613,6 +10613,8 @@ self: super: with self; {
 
   pandera = callPackage ../development/python-modules/pandera { };
 
+  pandoc = callPackage ../development/python-modules/pandoc { };
+
   pandoc-attributes = callPackage ../development/python-modules/pandoc-attributes { };
 
   pandoc-latex-environment = callPackage ../development/python-modules/pandoc-latex-environment { };
