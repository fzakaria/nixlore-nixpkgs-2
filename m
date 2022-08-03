From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cmake-language-server: move to pkgs/development/tools/misc
Date: Wed, 03 Aug 2022 01:30:40 +0000
Message-ID: <184933.patch.dcd7be06e82b@nixpkgs.nixlore.dev>
In-Reply-To: <184933@nixpkgs.nixlore.dev>
References: <184933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184933/commits/dcd7be06e82b41bea3f4e08970d34dba0b383a83
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/cmake-language-server/default.nix   | 47 -------------------
 .../disable-test-timeouts.patch               | 13 -----
 .../misc/cmake-language-server/default.nix    | 47 +++++++++++++++++++
 .../disable-test-timeouts.patch               | 13 +++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 61 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/development/tools/cmake-language-server/default.nix
 delete mode 100644 pkgs/development/tools/cmake-language-server/disable-test-timeouts.patch
 create mode 100644 pkgs/development/tools/misc/cmake-language-server/default.nix
 create mode 100644 pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch

diff --git a/pkgs/development/tools/cmake-language-server/default.nix b/pkgs/development/tools/cmake-language-server/default.nix
deleted file mode 100644
index 12c14fcb73b4..000000000000
--- a/pkgs/development/tools/cmake-language-server/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, poetry
-, pygls
-, pyparsing
-, cmake
-, pytest-datadir
-, pytestCheckHook
-}:
-
-buildPythonApplication rec {
-  pname = "cmake-language-server";
-  version = "0.1.4";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "regen100";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FOyyXSgoFpX4mOHFyZtVW618M1Xs7k+IioJzm1sdkKY=";
-  };
-
-  patches = [
-    # Test timeouts occasionally cause the build to fail
-    ./disable-test-timeouts.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'pyparsing = "^2.4"' 'pyparsing = "^3.0.6"'
-  '';
-
-  nativeBuildInputs = [ poetry ];
-  propagatedBuildInputs = [ pygls pyparsing ];
-
-  checkInputs = [ cmake pytest-datadir pytestCheckHook ];
-  dontUseCmakeConfigure = true;
-  pythonImportsCheck = [ "cmake_language_server" ];
-
-  meta = with lib; {
-    description = "CMake LSP Implementation";
-    homepage = "https://github.com/regen100/cmake-language-server";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kira-bruneau ];
-  };
-}
diff --git a/pkgs/development/tools/cmake-language-server/disable-test-timeouts.patch b/pkgs/development/tools/cmake-language-server/disable-test-timeouts.patch
deleted file mode 100644
index febe7cf77e71..000000000000
--- a/pkgs/development/tools/cmake-language-server/disable-test-timeouts.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tests/test_server.py b/tests/test_server.py
-index c0777f5..1184fb3 100644
---- a/tests/test_server.py
-+++ b/tests/test_server.py
-@@ -11,7 +11,7 @@ from pygls.types import (CompletionContext, CompletionParams,
-                          InitializeParams, Position, TextDocumentIdentifier,
-                          TextDocumentItem, TextDocumentPositionParams)
- 
--CALL_TIMEOUT = 2
-+CALL_TIMEOUT = None
- 
- 
- def _init(client: LanguageServer, root: Path):
diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
new file mode 100644
index 000000000000..12c14fcb73b4
--- /dev/null
+++ b/pkgs/development/tools/misc/cmake-language-server/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, poetry
+, pygls
+, pyparsing
+, cmake
+, pytest-datadir
+, pytestCheckHook
+}:
+
+buildPythonApplication rec {
+  pname = "cmake-language-server";
+  version = "0.1.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "regen100";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-FOyyXSgoFpX4mOHFyZtVW618M1Xs7k+IioJzm1sdkKY=";
+  };
+
+  patches = [
+    # Test timeouts occasionally cause the build to fail
+    ./disable-test-timeouts.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'pyparsing = "^2.4"' 'pyparsing = "^3.0.6"'
+  '';
+
+  nativeBuildInputs = [ poetry ];
+  propagatedBuildInputs = [ pygls pyparsing ];
+
+  checkInputs = [ cmake pytest-datadir pytestCheckHook ];
+  dontUseCmakeConfigure = true;
+  pythonImportsCheck = [ "cmake_language_server" ];
+
+  meta = with lib; {
+    description = "CMake LSP Implementation";
+    homepage = "https://github.com/regen100/cmake-language-server";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch b/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch
new file mode 100644
index 000000000000..febe7cf77e71
--- /dev/null
+++ b/pkgs/development/tools/misc/cmake-language-server/disable-test-timeouts.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/test_server.py b/tests/test_server.py
+index c0777f5..1184fb3 100644
+--- a/tests/test_server.py
++++ b/tests/test_server.py
+@@ -11,7 +11,7 @@ from pygls.types import (CompletionContext, CompletionParams,
+                          InitializeParams, Position, TextDocumentIdentifier,
+                          TextDocumentItem, TextDocumentPositionParams)
+ 
+-CALL_TIMEOUT = 2
++CALL_TIMEOUT = None
+ 
+ 
+ def _init(client: LanguageServer, root: Path):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dec06f3853ff..07b6bf1539ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15698,7 +15698,7 @@ with pkgs;
 
   cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
 
-  cmake-language-server = python3Packages.callPackage ../development/tools/cmake-language-server {
+  cmake-language-server = python3Packages.callPackage ../development/tools/misc/cmake-language-server {
     inherit cmake;
   };
 
