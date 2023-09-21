From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.keras: 2.11.0 -> 2.13.1, switching to creating build artifacts by ourselves
Date: Thu, 21 Sep 2023 10:09:12 +0000
Message-ID: <256470.patch.2f4473bfd773@nixpkgs.nixlore.dev>
In-Reply-To: <256470@nixpkgs.nixlore.dev>
References: <256470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256470/commits/2f4473bfd773762ae125a2c9100fe446c982aff5
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keras/default.nix          | 92 ++++++++++++++++---
 1 file changed, 79 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index a2a90aa851d3..771bfb291ea2 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,23 +1,69 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, buildBazelPackage, fetchFromGitHub
+, bazel_5, tensorflow, python
 , pytest, pytest-cov, pytest-xdist
 , six, numpy, scipy, pyyaml, h5py
 , keras-applications, keras-preprocessing
 }:
 
-buildPythonPackage rec {
+let
   pname = "keras";
-  version = "2.11.0";
-  format = "wheel";
+  version = "2.13.1";
+in
+let
+  pythonEnv = python.withPackages (_: [ tensorflow ]);
 
-  src = fetchPypi {
-    inherit format pname version;
-    hash = "sha256-OMb/8OqaiwaicXc2VlySpzyM2bHCOecSXMsYi3hI9l4=";
+  git-src = fetchFromGitHub {
+    owner = "keras-team";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DHomnFXiTeT7hwTvKU3dZtSGA6bFIb1xFVswCk70BTM=";
   };
+in
+let
+  bazel-build = buildBazelPackage rec {
+    inherit pname version;
 
-  nativeCheckInputs = [
-    pytest
-    pytest-cov
-    pytest-xdist
+    bazel = bazel_5;
+
+    postPatch = ''
+      rm -f .bazelversion
+    '';
+
+    bazelTargets = [
+      "'//keras/protobuf:*'"
+      "'//keras/api:*'"
+    ];
+
+    fetchAttrs = {
+      sha256 = "sha256-oBY2VRJGvxVxZRfYJBKSSlO6Zjcxed1CEck+FVIvmvU=";
+    };
+
+    buildAttrs = {
+      outputs = [ "out" ];
+
+      installPhase = ''
+        mkdir -p "$out"
+        cp -r "$bazelOut/execroot/org_keras/bazel-out/k8-opt/bin/keras" "$out"
+      '';
+    };
+
+    nativeBuildInputs = [ pythonEnv ];
+
+    src = git-src;
+  };
+in buildPythonPackage rec {
+  inherit pname version;
+  src = git-src;
+
+  postPatch = ''
+    ln -s keras/tools/pip_package/setup.py .
+    cp -r ${bazel-build}/keras/protobuf/* keras/protobuf
+    cp -r ${bazel-build}/keras/api/* keras/api
+    touch keras/protobuf/__init__.py
+  '';
+
+  buildInputs = [
+    tensorflow
   ];
 
   propagatedBuildInputs = [
@@ -25,8 +71,28 @@ buildPythonPackage rec {
     keras-applications keras-preprocessing
   ];
 
-  # Couldn't get tests working
-  doCheck = false;
+  nativeCheckInputs = [
+    tensorflow
+  ];
+
+  # Couldn't get bundled tests working
+  # Fit a simple model to random data
+  checkPhase = ''
+    ${python.interpreter} <<EOF
+    import tensorflow as tf
+    import numpy as np
+    np.random.seed(0)
+    tf.random.set_seed(0)
+    model = tf.keras.models.Sequential([
+        tf.keras.layers.Dense(1, activation="linear")
+    ])
+    model.compile(optimizer="sgd", loss="mse")
+
+    x = np.random.uniform(size=(1,1))
+    y = np.random.uniform(size=(1,))
+    model.fit(x, y, epochs=1)
+    EOF
+  '';
 
   meta = with lib; {
     description = "Deep Learning library for Theano and TensorFlow";
