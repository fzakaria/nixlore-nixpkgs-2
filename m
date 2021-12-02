From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pre-commit: move out of python3packages
Date: Thu, 02 Dec 2021 22:53:07 +0000
Message-ID: <148353.patch.fae7d2ccc789@nixpkgs.nixlore.dev>
In-Reply-To: <148353@nixpkgs.nixlore.dev>
References: <148353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148353/commits/fae7d2ccc7896d5c86f21baaf9bfd080d7ef989d
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pre-commit/default.nix     | 69 -------------------
 .../python-modules/pre-commit/hook-tmpl.patch | 15 ----
 ...he-hardcoded-path-to-python-binaries.patch | 26 -------
 pkgs/tools/misc/pre-commit/default.nix        | 57 +++++++++++++++
 pkgs/tools/misc/pre-commit/hook-tmpl.patch    | 15 ++++
 ...he-hardcoded-path-to-python-binaries.patch | 26 +++++++
 pkgs/tools/misc/wlc/default.nix               |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 -
 9 files changed, 100 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pre-commit/default.nix
 delete mode 100644 pkgs/development/python-modules/pre-commit/hook-tmpl.patch
 delete mode 100644 pkgs/development/python-modules/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch
 create mode 100644 pkgs/tools/misc/pre-commit/default.nix
 create mode 100644 pkgs/tools/misc/pre-commit/hook-tmpl.patch
 create mode 100644 pkgs/tools/misc/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch

diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
deleted file mode 100644
index 919f9725ae1b..000000000000
--- a/pkgs/development/python-modules/pre-commit/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, buildPythonPackage
-, cfgv
-, fetchPypi
-, identify
-, importlib-metadata
-, importlib-resources
-, nodeenv
-, python
-, pythonOlder
-, pyyaml
-, toml
-, virtualenv
-}:
-
-buildPythonPackage rec {
-  pname = "pre-commit";
-  version = "2.16.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "pre_commit";
-    sha256 = "sha256-/piXysgwqnFk29AqTnuQyuSWMEUc6IRkvKc9tIa6n2U=";
-  };
-
-  patches = [
-    ./languages-use-the-hardcoded-path-to-python-binaries.patch
-    ./hook-tmpl.patch
-  ];
-
-  propagatedBuildInputs = [
-    cfgv
-    identify
-    nodeenv
-    pyyaml
-    toml
-    virtualenv
-  ] ++ lib.optional (pythonOlder "3.8") [
-    importlib-metadata
-  ] ++ lib.optional (pythonOlder "3.7") [
-    importlib-resources
-  ];
-
-  # slow and impure
-  doCheck = false;
-
-  preFixup = ''
-    substituteInPlace $out/${python.sitePackages}/pre_commit/resources/hook-tmpl \
-      --subst-var-by pre-commit $out
-    substituteInPlace $out/${python.sitePackages}/pre_commit/languages/python.py \
-      --subst-var-by virtualenv ${virtualenv}
-    substituteInPlace $out/${python.sitePackages}/pre_commit/languages/node.py \
-      --subst-var-by nodeenv ${nodeenv}
-  '';
-
-  pythonImportsCheck = [
-    "pre_commit"
-  ];
-
-  meta = with lib; {
-    description = "A framework for managing and maintaining multi-language pre-commit hooks";
-    homepage = "https://pre-commit.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ borisbabic ];
-  };
-}
diff --git a/pkgs/development/python-modules/pre-commit/hook-tmpl.patch b/pkgs/development/python-modules/pre-commit/hook-tmpl.patch
deleted file mode 100644
index 1d5fd17274ba..000000000000
--- a/pkgs/development/python-modules/pre-commit/hook-tmpl.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/pre_commit/resources/hook-tmpl b/pre_commit/resources/hook-tmpl
-index 53d29f9..66a8ad3 100755
---- a/pre_commit/resources/hook-tmpl
-+++ b/pre_commit/resources/hook-tmpl
-@@ -10,9 +10,7 @@ ARGS=(hook-impl)
- HERE="$(cd "$(dirname "$0")" && pwd)"
- ARGS+=(--hook-dir "$HERE" -- "$@")
- 
--if [ -x "$INSTALL_PYTHON" ]; then
--    exec "$INSTALL_PYTHON" -mpre_commit "${ARGS[@]}"
--elif command -v pre-commit > /dev/null; then
-+if command -v pre-commit > /dev/null; then
-     exec pre-commit "${ARGS[@]}"
- else
-     echo '`pre-commit` not found.  Did you forget to activate your virtualenv?' 1>&2
diff --git a/pkgs/development/python-modules/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch b/pkgs/development/python-modules/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch
deleted file mode 100644
index 6d274aae3c07..000000000000
--- a/pkgs/development/python-modules/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/pre_commit/languages/node.py b/pre_commit/languages/node.py
-index 26f4919..4885ec1 100644
---- a/pre_commit/languages/node.py
-+++ b/pre_commit/languages/node.py
-@@ -82,7 +82,7 @@ def install_environment(
-         envdir = fr'\\?\{os.path.normpath(envdir)}'
-     with clean_path_on_failure(envdir):
-         cmd = [
--            sys.executable, '-mnodeenv', '--prebuilt', '--clean-src', envdir,
-+            '@nodeenv@/bin/nodeenv', '--prebuilt', '--clean-src', envdir,
-         ]
-         if version != C.DEFAULT:
-             cmd.extend(['-n', version])
-diff --git a/pre_commit/languages/python.py b/pre_commit/languages/python.py
-index 43b7280..f0f2338 100644
---- a/pre_commit/languages/python.py
-+++ b/pre_commit/languages/python.py
-@@ -192,7 +192,7 @@ def install_environment(
-         additional_dependencies: Sequence[str],
- ) -> None:
-     envdir = prefix.path(helpers.environment_dir(ENVIRONMENT_DIR, version))
--    venv_cmd = [sys.executable, '-mvirtualenv', envdir]
-+    venv_cmd = ['@virtualenv@/bin/virtualenv', envdir]
-     python = norm_version(version)
-     if python is not None:
-         venv_cmd.extend(('-p', python))
diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
new file mode 100644
index 000000000000..41d3ecf17872
--- /dev/null
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -0,0 +1,57 @@
+{ lib, python3Packages }:
+
+with python3Packages;
+buildPythonPackage rec {
+  pname = "pre-commit";
+  version = "2.16.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pre_commit";
+    sha256 = "sha256-/piXysgwqnFk29AqTnuQyuSWMEUc6IRkvKc9tIa6n2U=";
+  };
+
+  patches = [
+    ./languages-use-the-hardcoded-path-to-python-binaries.patch
+    ./hook-tmpl.patch
+  ];
+
+  propagatedBuildInputs = [
+    cfgv
+    identify
+    nodeenv
+    pyyaml
+    toml
+    virtualenv
+  ] ++ lib.optional (pythonOlder "3.8") [
+    importlib-metadata
+  ] ++ lib.optional (pythonOlder "3.7") [
+    importlib-resources
+  ];
+
+  # slow and impure
+  doCheck = false;
+
+  preFixup = ''
+    substituteInPlace $out/${python.sitePackages}/pre_commit/resources/hook-tmpl \
+      --subst-var-by pre-commit $out
+    substituteInPlace $out/${python.sitePackages}/pre_commit/languages/python.py \
+      --subst-var-by virtualenv ${virtualenv}
+    substituteInPlace $out/${python.sitePackages}/pre_commit/languages/node.py \
+      --subst-var-by nodeenv ${nodeenv}
+  '';
+
+  pythonImportsCheck = [
+    "pre_commit"
+  ];
+
+  meta = with lib; {
+    description = "A framework for managing and maintaining multi-language pre-commit hooks";
+    homepage = "https://pre-commit.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ borisbabic ];
+  };
+}
diff --git a/pkgs/tools/misc/pre-commit/hook-tmpl.patch b/pkgs/tools/misc/pre-commit/hook-tmpl.patch
new file mode 100644
index 000000000000..1d5fd17274ba
--- /dev/null
+++ b/pkgs/tools/misc/pre-commit/hook-tmpl.patch
@@ -0,0 +1,15 @@
+diff --git a/pre_commit/resources/hook-tmpl b/pre_commit/resources/hook-tmpl
+index 53d29f9..66a8ad3 100755
+--- a/pre_commit/resources/hook-tmpl
++++ b/pre_commit/resources/hook-tmpl
+@@ -10,9 +10,7 @@ ARGS=(hook-impl)
+ HERE="$(cd "$(dirname "$0")" && pwd)"
+ ARGS+=(--hook-dir "$HERE" -- "$@")
+ 
+-if [ -x "$INSTALL_PYTHON" ]; then
+-    exec "$INSTALL_PYTHON" -mpre_commit "${ARGS[@]}"
+-elif command -v pre-commit > /dev/null; then
++if command -v pre-commit > /dev/null; then
+     exec pre-commit "${ARGS[@]}"
+ else
+     echo '`pre-commit` not found.  Did you forget to activate your virtualenv?' 1>&2
diff --git a/pkgs/tools/misc/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch b/pkgs/tools/misc/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch
new file mode 100644
index 000000000000..6d274aae3c07
--- /dev/null
+++ b/pkgs/tools/misc/pre-commit/languages-use-the-hardcoded-path-to-python-binaries.patch
@@ -0,0 +1,26 @@
+diff --git a/pre_commit/languages/node.py b/pre_commit/languages/node.py
+index 26f4919..4885ec1 100644
+--- a/pre_commit/languages/node.py
++++ b/pre_commit/languages/node.py
+@@ -82,7 +82,7 @@ def install_environment(
+         envdir = fr'\\?\{os.path.normpath(envdir)}'
+     with clean_path_on_failure(envdir):
+         cmd = [
+-            sys.executable, '-mnodeenv', '--prebuilt', '--clean-src', envdir,
++            '@nodeenv@/bin/nodeenv', '--prebuilt', '--clean-src', envdir,
+         ]
+         if version != C.DEFAULT:
+             cmd.extend(['-n', version])
+diff --git a/pre_commit/languages/python.py b/pre_commit/languages/python.py
+index 43b7280..f0f2338 100644
+--- a/pre_commit/languages/python.py
++++ b/pre_commit/languages/python.py
+@@ -192,7 +192,7 @@ def install_environment(
+         additional_dependencies: Sequence[str],
+ ) -> None:
+     envdir = prefix.path(helpers.environment_dir(ENVIRONMENT_DIR, version))
+-    venv_cmd = [sys.executable, '-mvirtualenv', envdir]
++    venv_cmd = ['@virtualenv@/bin/virtualenv', envdir]
+     python = norm_version(version)
+     if python is not None:
+         venv_cmd.extend(('-p', python))
diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
index dd7c5f7942f8..979004e2fcad 100644
--- a/pkgs/tools/misc/wlc/default.nix
+++ b/pkgs/tools/misc/wlc/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pre-commit
 , python3
 }:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 337b830a3485..d7e1f7b3663f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8781,7 +8781,7 @@ with pkgs;
 
   pptpd = callPackage ../tools/networking/pptpd {};
 
-  pre-commit = with python3Packages; toPythonApplication pre-commit;
+  pre-commit = callPackage ../tools/misc/pre-commit { };
 
   pretty-simple = callPackage ../development/tools/pretty-simple { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40e0c5b44ff8..471d4edcfa9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6074,8 +6074,6 @@ in {
 
   prefixed = callPackage ../development/python-modules/prefixed { };
 
-  pre-commit = callPackage ../development/python-modules/pre-commit { };
-
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
 
   preggy = callPackage ../development/python-modules/preggy { };
