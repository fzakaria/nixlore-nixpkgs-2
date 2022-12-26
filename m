From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.hydra-core: rename from hydra
Date: Mon, 26 Dec 2022 17:55:10 +0000
Message-ID: <207851.patch.56918eebbaeb@nixpkgs.nixlore.dev>
In-Reply-To: <207851@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851/commits/56918eebbaeb5e7cdd1101e8fc707b89716440fe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hydra-core/default.nix     | 64 +++++++++++++++++++
 .../python-modules/hydra/default.nix          | 64 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/python-modules/hydra-core/default.nix
 delete mode 100644 pkgs/development/python-modules/hydra/default.nix

diff --git a/pkgs/development/python-modules/hydra-core/default.nix b/pkgs/development/python-modules/hydra-core/default.nix
new file mode 100644
index 000000000000..4cd6e1b60253
--- /dev/null
+++ b/pkgs/development/python-modules/hydra-core/default.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, lib
+, antlr4-python3-runtime
+, buildPythonPackage
+, fetchFromGitHub
+, importlib-resources
+, jre_headless
+, omegaconf
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "hydra-core";
+  version = "1.3.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "hydra";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4FOh1Jr+LM8ffh/xcAqMqKudKbXb2DZdxU+czq2xwxs=";
+  };
+
+  nativeBuildInputs = [
+    jre_headless
+  ];
+
+  propagatedBuildInputs = [
+    antlr4-python3-runtime
+    omegaconf
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    importlib-resources
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  # Test environment setup broken under Nix for a few tests:
+  disabledTests = [
+    "test_bash_completion_with_dot_in_path"
+    "test_install_uninstall"
+    "test_config_search_path"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_hydra.py"
+  ];
+
+  pythonImportsCheck = [
+    "hydra"
+  ];
+
+  meta = with lib; {
+    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
+    description = "A framework for configuring complex applications";
+    homepage = "https://hydra.cc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/development/python-modules/hydra/default.nix b/pkgs/development/python-modules/hydra/default.nix
deleted file mode 100644
index f858e39cfdaa..000000000000
--- a/pkgs/development/python-modules/hydra/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ stdenv
-, lib
-, antlr4-python3-runtime
-, buildPythonPackage
-, fetchFromGitHub
-, importlib-resources
-, jre_headless
-, omegaconf
-, pytestCheckHook
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "hydra";
-  version = "1.3.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "facebookresearch";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-4FOh1Jr+LM8ffh/xcAqMqKudKbXb2DZdxU+czq2xwxs=";
-  };
-
-  nativeBuildInputs = [
-    jre_headless
-  ];
-
-  propagatedBuildInputs = [
-    antlr4-python3-runtime
-    omegaconf
-  ] ++ lib.optionals (pythonOlder "3.9") [
-    importlib-resources
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  # Test environment setup broken under Nix for a few tests:
-  disabledTests = [
-    "test_bash_completion_with_dot_in_path"
-    "test_install_uninstall"
-    "test_config_search_path"
-  ];
-
-  disabledTestPaths = [
-    "tests/test_hydra.py"
-  ];
-
-  pythonImportsCheck = [
-    "hydra"
-  ];
-
-  meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
-    description = "A framework for configuring complex applications";
-    homepage = "https://hydra.cc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f80001e94fa..69241e9fccf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4385,7 +4385,7 @@ self: super: with self; {
 
   hy = callPackage ../development/python-modules/hy { };
 
-  hydra = callPackage ../development/python-modules/hydra { };
+  hydra-core = callPackage ../development/python-modules/hydra-core { };
 
   hydra-check = callPackage ../development/python-modules/hydra-check { };
 
