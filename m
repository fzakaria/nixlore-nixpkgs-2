From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pylsp-rope: init at 0.1.11
Date: Tue, 16 May 2023 07:08:54 +0000
Message-ID: <232167.patch.b50c20fd67c4@nixpkgs.nixlore.dev>
In-Reply-To: <232167@nixpkgs.nixlore.dev>
References: <232167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232167/commits/b50c20fd67c461ec34871296d7de74b0e01df926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylsp-rope/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylsp-rope/default.nix

diff --git a/pkgs/development/python-modules/pylsp-rope/default.nix b/pkgs/development/python-modules/pylsp-rope/default.nix
new file mode 100644
index 000000000000..1199f40eaeec
--- /dev/null
+++ b/pkgs/development/python-modules/pylsp-rope/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, rope
+, pytestCheckHook
+, python-lsp-server
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pylsp-rope";
+  version = "0.1.11";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SKrfmT2vpej8oRCLSlQxMUz4C8eM/91WQA6tnEB1U74=";
+  };
+
+  propagatedBuildInputs = [
+    rope
+    python-lsp-server
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pylsp_rope"
+  ];
+
+  meta = with lib; {
+    description = "Extended refactoring capabilities for Python LSP Server using Rope";
+    homepage = "https://github.com/python-rope/pylsp-rope";
+    license = licenses.mit;
+    maintainers = with maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 348b9e913e3d..75882933ed29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8712,6 +8712,8 @@ self: super: with self; {
 
   pylsp-mypy = callPackage ../development/python-modules/pylsp-mypy { };
 
+  pylsp-rope = callPackage ../development/python-modules/pylsp-rope { };
+
   pylpsd = callPackage ../development/python-modules/pylpsd { };
 
   pylti = callPackage ../development/python-modules/pylti { };
