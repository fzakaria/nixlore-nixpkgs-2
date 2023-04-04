From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.{torch,tensorflow}: add libstdc++ mismatch check
Date: Tue, 04 Apr 2023 18:04:39 +0000
Message-ID: <224686.patch.bc301cad9225@nixpkgs.nixlore.dev>
In-Reply-To: <224686@nixpkgs.nixlore.dev>
References: <224686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224686/commits/bc301cad92256950cf58d3c497baca2992996251
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix          |  9 +++++++++
 pkgs/development/python-modules/torch/default.nix  | 14 +++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index d2549f7b057f..925a6c229b3e 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -20,6 +20,7 @@
 , cudaSupport ? false
 , cudaPackages ? { }
 , cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities
+, load_libstdcxx
 , mklSupport ? false, mkl
 , tensorboardSupport ? true
 # XLA without CUDA is broken
@@ -529,7 +530,15 @@ in buildPythonPackage {
     keras
     portpicker
     tblib
+    load_libstdcxx
   ];
+
+  pythonImportsCheck = [
+    "tensorflow"
+    "tensorflow.compat.v1"
+    "load_libstdcxx"
+  ];
+
   checkPhase = ''
     ${python.interpreter} <<EOF
     # A simple "Hello world"
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 062fcea4334a..2019e00b2951 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
+  load_libstdcxx,
   cudaSupport ? false, cudaPackages, magma,
   useSystemNccl ? true,
   MPISupport ? false, mpi,
@@ -297,9 +298,20 @@ in buildPythonPackage rec {
 
   pythonImportsCheck = [
     "torch"
+
+    # Verify we can load a library built against the normal stdenv's libstdc++
+    # after loading `torch`
+    # This is important when e.g. building pytorch with the older
+    # nvcc-compatible gcc
+    "load_libstdcxx"
   ];
 
-  nativeCheckInputs = [ hypothesis ninja psutil ];
+  nativeCheckInputs = [
+    hypothesis
+    load_libstdcxx
+    ninja
+    psutil
+  ];
 
   checkPhase = with lib.versions; with lib.strings; concatStringsSep " " [
     "runHook preCheck"
