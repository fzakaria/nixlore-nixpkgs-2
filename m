From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fairseq: init at 0.10.2
Date: Tue, 15 Feb 2022 20:21:40 +0000
Message-ID: <160206.patch.3b4512affed0@nixpkgs.nixlore.dev>
In-Reply-To: <160206@nixpkgs.nixlore.dev>
References: <160206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160206/commits/3b4512affed042a5bab8debdd6a41b0eb7d143da
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fairseq/default.nix        | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/fairseq/default.nix

diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
new file mode 100644
index 000000000000..5b3c4d06a964
--- /dev/null
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -0,0 +1,94 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, pythonAtLeast
+, fetchFromGitHub
+
+# Native build inputs
+, cython
+, which
+
+# Build inputs
+, pybind11
+
+# Propagated build inputs
+, cffi
+, hydra
+, numpy
+, pytorch
+, regex
+, sacrebleu
+, tqdm
+, dataclasses
+
+# Check inputs
+, pytestCheckHook
+#, apex
+}:
+
+buildPythonPackage rec {
+  pname = "fairseq";
+  version = "0.10.2";
+
+  # Pypi source package doesn't contain tests
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "fairseq";
+    rev = "v${version}";
+    sha256 = "sha256:0k3lihngpy22mr6vgnvfmp7ngs91xijs24m64s7205lx3lyv7maq";
+  };
+
+  disabled = ! (pythonAtLeast "3.6");
+
+  nativeBuildInputs = [
+    cython
+    which
+  ];
+
+  buildInputs = [
+    pybind11
+  ];
+
+  propagatedBuildInputs = [
+    cffi
+    hydra
+    numpy
+    pytorch
+    regex
+    sacrebleu
+    tqdm
+  ] ++ lib.optional (pythonOlder "3.7") [
+    dataclasses
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    # apex
+  ];
+
+  pythonImportsCheck = [ "fairseq" ];
+
+  postPatch =
+    ''
+      substituteInPlace setup.py \
+        --replace '"dataclasses"' "'dataclasses; python_version<\"3.7\"'"
+    '';
+
+  disabledTestPaths = [
+    # FIXME: these megatron tests import the optional nvidia apex package
+    "fairseq/model_parallel/megatron/mpu/tests/test_cross_entropy.py"
+    "fairseq/model_parallel/megatron/mpu/tests/test_data.py"
+    "fairseq/model_parallel/megatron/mpu/tests/test_initialize.py"
+    "fairseq/model_parallel/megatron/mpu/tests/test_layers.py"
+    "fairseq/model_parallel/megatron/mpu/tests/test_random.py"
+  ];
+
+  meta = with lib; {
+    description = "Facebook AI Research Sequence-to-Sequence Toolkit";
+    homepage = "https://github.com/pytorch/fairseq";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+    broken = true; # A large number of tests are still failing
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989fcc901e5b..2e2116a39930 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2737,6 +2737,8 @@ in {
 
   factory_boy = callPackage ../development/python-modules/factory_boy { };
 
+  fairseq = callPackage ../development/python-modules/fairseq { };
+
   fake_factory = callPackage ../development/python-modules/fake_factory { };
 
   fake-useragent = callPackage ../development/python-modules/fake-useragent { };
