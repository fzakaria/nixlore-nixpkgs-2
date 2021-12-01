From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Wed, 01 Dec 2021 13:05:39 +0000
Message-ID: <148147.patch.8570783b8f64@nixpkgs.nixlore.dev>
In-Reply-To: <148147@nixpkgs.nixlore.dev>
References: <148147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148147/commits/8570783b8f6439d93ca002ff2a35222ad613aa97
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index a63ae47ba747..82a2dfb15c27 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -3,7 +3,7 @@
 # Python deps
 , buildPythonPackage, pythonOlder, python
 # Python libraries
-, numpy, absl-py
+, numpy, tensorflow-tensorboard, absl-py
 , setuptools, wheel, keras, keras-preprocessing, google-pasta
 , opt-einsum, astunparse, h5py
 , termcolor, grpcio, six, wrapt, protobuf, tensorflow-estimator
@@ -461,7 +461,13 @@ in buildPythonPackage {
   # Actual tests are slow and impure.
   # TODO try to run them anyway
   # TODO better test (files in tensorflow/tools/ci_build/builds/*test)
-  checkInputs = [ keras ];
+  checkInputs = [
+    keras
+
+    # WARNING:root:Limited tf.summary API due to missing TensorBoard installation.
+    # WARNING:root:Limited tf.compat.v2.summary API due to missing TensorBoard installation
+    (tensorflow-tensorboard.override { tensorflow = null; })
+  ];
   checkPhase = ''
     ${python.interpreter} <<EOF
     # A simple "Hello world"
