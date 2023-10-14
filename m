From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] autogptq
Date: Sat, 14 Oct 2023 00:13:47 +0000
Message-ID: <260968.patch.8cf1e4c7e30e@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/8cf1e4c7e30e092b98583d92cea62da2fe2a24e9
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autogptq/default.nix       | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/autogptq/default.nix

diff --git a/pkgs/development/python-modules/autogptq/default.nix b/pkgs/development/python-modules/autogptq/default.nix
new file mode 100644
index 000000000000..e618d5eaa910
--- /dev/null
+++ b/pkgs/development/python-modules/autogptq/default.nix
@@ -0,0 +1,80 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, safetensors
+, accelerate
+, rouge
+, peft
+, transformers
+, datasets
+, torch
+, cudaPackages
+, rocmPackages
+, symlinkJoin
+, which
+, ninja
+, pybind11
+, gcc11Stdenv
+}:
+
+let
+  cuda-native-redist = symlinkJoin {
+    name = "cuda-redist";
+    paths = with cudaPackages; [
+      cuda_cudart # cuda_runtime.h
+      cuda_nvcc
+    ];
+  };
+in
+
+buildPythonPackage {
+  pname = "autogptq";
+  version = "0.4.2";
+  format = "setuptools";
+
+  BUILD_CUDA_EXT = "1";
+
+  CUDA_HOME = cuda-native-redist;
+  CUDA_VERSION = cudaPackages.cudaVersion;
+
+  buildInputs = [
+    pybind11
+    cudaPackages.cudatoolkit
+  ];
+
+  preBuild = ''
+    export PATH=${gcc11Stdenv.cc}/bin:$PATH
+  '';
+
+  nativeBuildInputs = [
+    which
+    ninja
+    rocmPackages.clr
+  ];
+
+  src = fetchFromGitHub {
+    owner = "PanQiWei";
+    repo = "AutoGPTQ";
+    rev = "51c043c6bef1380e121474ad73ea2a22f2fb5737";
+    hash = "sha256-O/ox/VSMgvqK9SWwlaz8o12fLkz9591p8CVC3e8POQI=";
+  };
+
+  pythonImportsCheck = [ "auto_gptq" ];
+
+  propagatedBuildInputs = [
+    safetensors
+    accelerate
+    rouge
+    peft
+    transformers
+    datasets
+    torch
+  ];
+
+  meta = with lib; {
+    description = "An easy-to-use LLMs quantization package with user-friendly apis, based on GPTQ algorithm";
+    homepage = "https://github.com/PanQiWei/AutoGPTQ";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c9cabdada15..ea2848967128 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -912,6 +912,8 @@ self: super: with self; {
 
   autoflake = callPackage ../development/python-modules/autoflake { };
 
+  autogptq = callPackage ../development/python-modules/autogptq { };
+
   autograd = callPackage ../development/python-modules/autograd { };
 
   autograd-gamma = callPackage ../development/python-modules/autograd-gamma { };
