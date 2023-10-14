From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] torch-grammar
Date: Sat, 14 Oct 2023 00:13:59 +0000
Message-ID: <260968.patch.efe60fa7fa25@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/efe60fa7fa2534b99e51d228d8a47eb9a371ed98
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-grammar/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-grammar/default.nix

diff --git a/pkgs/development/python-modules/torch-grammar/default.nix b/pkgs/development/python-modules/torch-grammar/default.nix
new file mode 100644
index 000000000000..4ad74e61faa9
--- /dev/null
+++ b/pkgs/development/python-modules/torch-grammar/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, sentencepiece
+, torch
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "torch-grammar";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "torch_grammar";
+    inherit version;
+    hash = "sha256-bVmv/OjLk3r20NvpYFr8r6IoOzJwq2DNMKRFVHm7dTA=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    sentencepiece
+    torch
+    transformers
+  ];
+
+  pythonImportsCheck = [ "torch_grammar" ];
+
+  meta = with lib; {
+    description = "Restrict LLM generations to a context-free grammar";
+    homepage = "https://pypi.org/project/torch-grammar/";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66cad29ba855..c1057173334a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14168,6 +14168,8 @@ self: super: with self; {
     openai-triton = self.openai-triton-bin;
   };
 
+  torch-grammar = callPackage ../development/python-modules/torch-grammar.nix { };
+
   torchWithCuda = self.torch.override {
     magma = pkgs.magma-cuda-static;
     openai-triton = self.openai-triton-cuda;
