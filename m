From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accelerate: init at 0.18.0
Date: Wed, 19 Apr 2023 20:25:04 +0000
Message-ID: <227133.patch.b2dd42e61941@nixpkgs.nixlore.dev>
In-Reply-To: <227133@nixpkgs.nixlore.dev>
References: <227133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227133/commits/b2dd42e61941e09af15f21433b31dc06f22bc8b1
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/accelerate/default.nix     | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/accelerate/default.nix

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
new file mode 100644
index 000000000000..cc1b66c9e4ca
--- /dev/null
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, packaging
+, psutil
+, pyyaml
+, torch
+, evaluate
+, parameterized
+, pytest-subtests
+, pytestCheckHook
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "accelerate";
+  version = "0.18.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "accelerate";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fCIvVbMaWAWzRfPc5/1CZq3gZ8kruuk9wBt8mzLHmyw=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    packaging
+    psutil
+    pyyaml
+    torch
+  ];
+
+  nativeCheckInputs = [
+    evaluate
+    parameterized
+    pytest-subtests
+    pytestCheckHook
+    transformers
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    export PATH="$out/bin:$PATH"
+  '';
+
+  pythonImportsCheck = [
+    "accelerate"
+  ];
+
+  disabledTests = [
+    # Requires access to HuggingFace to download checkpoints
+    "test_infer_auto_device_map_on_t0pp"
+
+    # Test needs to be updated for PyTorch 2.0
+    "test_gradient_sync_cpu_multi"
+  ];
+
+  disabledTestPaths = [
+    # Files under this path are used as scripts in tests,
+    # and shouldn't be treated as pytest sources
+    "src/accelerate/test_utils/scripts"
+
+    # Requires access to HuggingFace to download checkpoints
+    "tests/test_examples.py"
+  ];
+
+  meta = with lib; {
+    description = "A simple way to train and use PyTorch models with multi-GPU, TPU, mixed-precision";
+    homepage = "https://github.com/huggingface/accelerate";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 548d2698591d..d2f3f40bb6d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20,6 +20,8 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  accelerate = callPackage ../development/python-modules/accelerate { };
+
   accessible-pygments = callPackage ../development/python-modules/accessible-pygments { };
 
   accuweather = callPackage ../development/python-modules/accuweather { };
