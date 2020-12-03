From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coremltools: init at 4.1
Date: Thu, 03 Dec 2020 22:10:31 +0000
Message-ID: <105834.patch.daccb09d6092@nixpkgs.nixlore.dev>
In-Reply-To: <105834@nixpkgs.nixlore.dev>
References: <105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105834/commits/daccb09d6092f5866fc4da254f7523b08bb6231d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coremltools/default.nix    | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/coremltools/default.nix

diff --git a/pkgs/development/python-modules/coremltools/default.nix b/pkgs/development/python-modules/coremltools/default.nix
new file mode 100644
index 000000000000..c8bb060e4ec8
--- /dev/null
+++ b/pkgs/development/python-modules/coremltools/default.nix
@@ -0,0 +1,80 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, attrs
+, numpy
+, packaging
+, protobuf
+, scipy
+, six
+, sympy
+, tqdm
+, isPy38
+, onnx
+, pandas
+, pillow
+, pytestCheckHook
+, pytorch
+, scikitlearn
+, torchvision
+}:
+
+buildPythonPackage rec {
+  pname = "coremltools";
+  version = "4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "cd652282431ba6b9b62744888138fb24289dcc0ef0811a8bb6ab85f9b4f6dffd";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+    numpy
+    packaging
+    protobuf
+    scipy
+    six
+    sympy
+    tqdm
+  ];
+
+  # attr should not be there
+  # the correct name is attrs (which is already in the list)
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace '"attr",' ""
+  '';
+
+  # Python3.7 fails due to test failures related to pytorch
+  # Python3.9 fails because boto fails to build
+  doCheck = isPy38;
+
+  checkInputs = [
+    onnx
+    pandas
+    pillow
+    pytestCheckHook
+    pytorch
+    scikitlearn
+    torchvision
+  ];
+
+  # skip tests which require downloaded models or macOS
+  disabledTests = [
+    "test_convert_torch_vision_mobilenet_v2"
+    "test_lrn_model"
+    "test_nn_fp16_make_updatable_fail"
+    "test_nn_partial_fp16_make_updatable_quantized_layer_fail"
+    "test_no_inputs"
+    "test_pixel_shuffle"
+    "test_torch_enumerated_shapes"
+  ];
+
+  meta = with lib; {
+    homepage = "https://coremltools.readme.io";
+    description = "Community Tools for Core ML";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1383da95742..e3071959e1c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1527,6 +1527,8 @@ in {
 
   coreapi = callPackage ../development/python-modules/coreapi { };
 
+  coremltools = callPackage ../development/python-modules/coremltools { };
+
   coreschema = callPackage ../development/python-modules/coreschema { };
 
   cornice = callPackage ../development/python-modules/cornice { };
