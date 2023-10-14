From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] hf-doc-builder
Date: Sat, 14 Oct 2023 00:13:54 +0000
Message-ID: <260968.patch.6205dc955fd3@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/6205dc955fd32093e63af6094f42c763a8c00cb7
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hf-doc-builder/default.nix | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/hf-doc-builder/default.nix

diff --git a/pkgs/development/python-modules/hf-doc-builder/default.nix b/pkgs/development/python-modules/hf-doc-builder/default.nix
new file mode 100644
index 000000000000..e0e7668f40bc
--- /dev/null
+++ b/pkgs/development/python-modules/hf-doc-builder/default.nix
@@ -0,0 +1,87 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, git-python
+, gql
+, nbformat
+, packaging
+, pyyaml
+, requests
+, tqdm
+, black
+, flake8
+, isort
+, pytest
+, pytest-xdist
+, tokenizers
+, torch
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "hf-doc-builder";
+  version = "0.4.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I8AnfIa9IK5lXAn8oHJzyvJT51VNFFmnKIWhhhYhVI0=";
+  };
+
+  propagatedBuildInputs = [
+    git-python
+    gql
+    nbformat
+    packaging
+    pyyaml
+    requests
+    tqdm
+  ];
+
+  passthru.optional-dependencies = {
+    all = [
+      black
+      flake8
+      isort
+      pytest
+      pytest-xdist
+      tokenizers
+      torch
+      transformers
+    ];
+    dev = [
+      black
+      flake8
+      isort
+      pytest
+      pytest-xdist
+      tokenizers
+      torch
+      transformers
+    ];
+    quality = [
+      black
+      flake8
+      isort
+    ];
+    testing = [
+      pytest
+      pytest-xdist
+      tokenizers
+      torch
+      transformers
+    ];
+    transformers = [
+      transformers
+    ];
+  };
+
+  pythonImportsCheck = [ "hf-doc-builder" ];
+
+  meta = with lib; {
+    description = "Doc building utility";
+    homepage = "https://github.com/huggingface/doc-builder";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2056cc0aa68..add324b0a4e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5025,6 +5025,8 @@ self: super: with self; {
 
   hfst = callPackage ../development/python-modules/hfst { };
 
+  hf-doc-builder = callPackage ../development/python-modules/hf-doc-builder { };
+
   hg-commitsigs = callPackage ../development/python-modules/hg-commitsigs { };
 
   hg-evolve = callPackage ../development/python-modules/hg-evolve { };
