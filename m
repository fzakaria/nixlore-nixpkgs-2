From: "Lite Ye" <yelite958@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Wed, 01 Feb 2023 05:42:49 +0000
Message-ID: <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
In-Reply-To: <213907@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907/commits/5534a65f35770dab33db09665cc81eb459c3a590
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onnx-graphsurgeon/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnx-graphsurgeon/default.nix

diff --git a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
new file mode 100644
index 000000000000..5c9a309d84ad
--- /dev/null
+++ b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, fetchFromGitHub
+, setuptools
+, buildPythonPackage
+, onnx
+, numpy
+}:
+
+buildPythonPackage {
+  pname = "onnx-graphsurgeon";
+  version = "0.3.25";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "TensorRT";
+    rev = "8.5.2";
+    hash = "sha256-IvfMj1/m8NXEOHQdGTFMCy4ra1DuxFCEIDWvwymh7PU=";
+    sparseCheckout = [
+      "tools/onnx-graphsurgeon"
+    ];
+  };
+
+  preBuild = "cd tools/onnx-graphsurgeon";
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    onnx
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "onnx_graphsurgeon"
+  ];
+
+  meta = with lib; {
+    description = "Provides a convenient way to create and modify ONNX models";
+    homepage = "https://github.com/nvidia/tensorrt/tools/onnx-graphsurgeon";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ yelite ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c90ed8cdc27b..5735809d2284 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7519,6 +7519,8 @@ self: super: with self; {
     protobuf = protobuf3;
   };
 
+  onnx-graphsurgeon = callPackage ../development/python-modules/onnx-graphsurgeon { };
+
   onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common {
     protobuf = protobuf3;
   };
