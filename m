From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] commitizen: 2.42.1 -> 3.5.2
Date: Fri, 30 Jun 2023 19:00:55 +0000
Message-ID: <240782.patch.56963d1234c2@nixpkgs.nixlore.dev>
In-Reply-To: <240782@nixpkgs.nixlore.dev>
References: <240782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240782/commits/56963d1234c2355312dde54b78fdedf85bdadc1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: commitizen-tools/commitizen@refs/tags/v2.42.1...3.5.2

Changelog: https://github.com/commitizen-tools/commitizen/blob/v3.5.2/CHANGELOG.md
---
 .../version-management/commitizen/default.nix | 78 +++++++------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 30 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
index ab15b09a4d18..7cdcc5bf812b 100644
--- a/pkgs/applications/version-management/commitizen/default.nix
+++ b/pkgs/applications/version-management/commitizen/default.nix
@@ -1,79 +1,60 @@
-{ buildPythonApplication
-, charset-normalizer
-, colorama
+{ lib
 , commitizen
-, decli
 , fetchFromGitHub
 , git
-, jinja2
-, lib
-, packaging
-, poetry-core
-, py
-, pytest-freezer
-, pytest-mock
-, pytest-regressions
-, pytestCheckHook
-, pyyaml
-, questionary
-, termcolor
+, python3
 , testers
-, tomlkit
-, typing-extensions
-, argcomplete
-, nix-update-script
-, pre-commit
 }:
 
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "commitizen";
-  version = "2.42.1";
+  version = "3.5.2";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-lrZfMqmslwx3B2WkvFosm3EmCHgpZEA/fOzR6UYf6f8=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4m3NCnGUX9lHCk6czwzxXLqf8GLi2u2A/crBZYTyplA=";
   };
 
-  format = "pyproject";
-
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [
+    "decli"
+  ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'charset-normalizer = "^2.1.0"' 'charset-normalizer = "*"' \
-      --replace 'argcomplete = ">=1.12.1,<2.1"' 'argcomplete = ">=1.12.1"'
-  '';
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
+    argcomplete
     charset-normalizer
-    termcolor
-    questionary
     colorama
     decli
-    tomlkit
+    importlib-metadata
     jinja2
-    pyyaml
-    argcomplete
-    typing-extensions
     packaging
+    pyyaml
+    questionary
+    termcolor
+    tomlkit
   ];
 
-  doCheck = true;
-
-  nativeCheckInputs = [
-    pre-commit
+  nativeCheckInputs = with python3.pkgs; [
+    argcomplete
+    deprecated
+    git
     py
-    pytestCheckHook
     pytest-freezer
     pytest-mock
     pytest-regressions
-    argcomplete
-    git
+    pytestCheckHook
   ];
 
-  # the tests require a functional git installation
+  doCheck = true;
+
+  # The tests require a functional git installation
   # which requires a valid HOME directory.
   preCheck = ''
     export HOME="$(mktemp -d)"
@@ -101,7 +82,6 @@ buildPythonApplication rec {
       package = commitizen;
       command = "cz version";
     };
-    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd9f78d1f96c..0de1d219bedf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4408,7 +4408,7 @@ with pkgs;
 
   comma = callPackage ../tools/package-management/comma { };
 
-  commitizen = python3Packages.callPackage ../applications/version-management/commitizen { };
+  commitizen = callPackage ../applications/version-management/commitizen { };
 
   common-licenses = callPackage ../data/misc/common-licenses { };
 
