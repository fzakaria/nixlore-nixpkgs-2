From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_cmake-language-server:_0.1.4_=E2=86=92_0.1.5?=
Date: Wed, 03 Aug 2022 01:30:42 +0000
Message-ID: <184933.patch.3c98399b9da0@nixpkgs.nixlore.dev>
In-Reply-To: <184933@nixpkgs.nixlore.dev>
References: <184933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184933/commits/3c98399b9da00c5cdb6405d3ab58f8e73b1dae09
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cmake-language-server/default.nix    | 26 ++++++++++++++-----
 .../disable-test-timeouts.patch               | 10 +++----
 .../use-latest-pygls.patch                    |  4 +--
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
index deb5599770f0..fcaac283029a 100644
--- a/pkgs/development/tools/misc/cmake-language-server/default.nix
+++ b/pkgs/development/tools/misc/cmake-language-server/default.nix
@@ -2,6 +2,7 @@
 , buildPythonApplication
 , fetchFromGitHub
 , poetry
+, cmake-format
 , pygls
 , pyparsing
 , cmake
@@ -11,14 +12,14 @@
 
 buildPythonApplication rec {
   pname = "cmake-language-server";
-  version = "0.1.4";
+  version = "0.1.5";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "regen100";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FOyyXSgoFpX4mOHFyZtVW618M1Xs7k+IioJzm1sdkKY=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-4GchuxArSJKnl28ckefJgbqxyf1fOU0DUj8R50upTcQ=";
   };
 
   patches = [
@@ -34,10 +35,23 @@ buildPythonApplication rec {
       --replace 'pyparsing = "^2.4"' 'pyparsing = "^3.0.6"'
   '';
 
-  nativeBuildInputs = [ poetry ];
-  propagatedBuildInputs = [ pygls pyparsing ];
+  nativeBuildInputs = [
+    poetry
+  ];
+
+  propagatedBuildInputs = [
+    cmake-format
+    pygls
+    pyparsing
+  ];
+
+  checkInputs = [
+    cmake
+    cmake-format
+    pytest-datadir
+    pytestCheckHook
+  ];
 
-  checkInputs = [ cmake pytest-datadir pytestCheckHook ];
   dontUseCmakeConfigure = true;
   pythonImportsCheck = [ "cmake_language_server" ];
 
diff --git a/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch b/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch
index febe7cf77e71..6b66681056bb 100644
--- a/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch
+++ b/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch
@@ -1,13 +1,13 @@
 diff --git a/tests/test_server.py b/tests/test_server.py
-index c0777f5..1184fb3 100644
+index 2d09bb2..59a122a 100644
 --- a/tests/test_server.py
 +++ b/tests/test_server.py
-@@ -11,7 +11,7 @@ from pygls.types import (CompletionContext, CompletionParams,
-                          InitializeParams, Position, TextDocumentIdentifier,
-                          TextDocumentItem, TextDocumentPositionParams)
+@@ -26,7 +26,7 @@ from pygls.lsp.types import (
+ )
+ from pygls.server import LanguageServer
  
 -CALL_TIMEOUT = 2
 +CALL_TIMEOUT = None
  
  
- def _init(client: LanguageServer, root: Path):
+ def _init(client: LanguageServer, root: Path) -> None:
diff --git a/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch b/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
index 5e1d80dd8788..3ff3171aa3b3 100644
--- a/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
+++ b/pkgs/development/tools/misc/cmake-language-server/use-latest-pygls.patch
@@ -1,5 +1,5 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index bc6251d..39d6686 100644
+index 417df1d..0f59857 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
 @@ -19,7 +19,7 @@ classifiers = [
@@ -8,6 +8,6 @@ index bc6251d..39d6686 100644
  python = "^3.6"
 -pygls = "^0.11"
 +pygls = "^0.12"
- pyparsing = "^2.4"
  importlib-metadata = {version = "^4.8", python = "<3.8"}
  
+ [tool.poetry.dev-dependencies]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07b6bf1539ba..c4896b0d85eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15699,7 +15699,7 @@ with pkgs;
   cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
 
   cmake-language-server = python3Packages.callPackage ../development/tools/misc/cmake-language-server {
-    inherit cmake;
+    inherit cmake cmake-format;
   };
 
   # Does not actually depend on Qt 5
