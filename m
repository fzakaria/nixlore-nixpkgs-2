From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] onnx: update to support abseil CXX language standard requirement
Date: Fri, 23 Jun 2023 05:09:08 +0000
Message-ID: <239291.patch.062a9c491224@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291/commits/062a9c4912240d05f8cc742436eaac7adfe662b4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/onnx/default.nix   | 39 +++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/onnx/default.nix b/pkgs/development/libraries/science/math/onnx/default.nix
index 74faf224290b..0dfb43645255 100644
--- a/pkgs/development/libraries/science/math/onnx/default.nix
+++ b/pkgs/development/libraries/science/math/onnx/default.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
   # nativeBuildInputs
@@ -21,6 +22,7 @@
   buildSharedLibs ? true,
 }: let
   gtestStatic = gtest.override {static = true;};
+  # protobuf-17 = protobuf.override {};
   setBuildSharedLibrary = bool:
     if bool
     then "shared"
@@ -29,15 +31,27 @@ in
   stdenv.mkDerivation (finalAttrs: {
     strictDeps = true;
     pname = "onnx";
-    version = "1.14.0";
+    # TODO(@connorbaker): Can't use our current version of onnx due to this issue: https://github.com/onnx/onnx/issues/5430; requires us to use a version of onnx that is not yet released because the patchset isn't clean.
+    version = "8a980683df9acbcb82dc3385fc7eb8cce4ed840f";
 
     src = fetchFromGitHub {
       owner = finalAttrs.pname;
       repo = finalAttrs.pname;
-      rev = "refs/tags/v${finalAttrs.version}";
-      hash = "sha256-f+s25Y/jGosaSdoZY6PE3j6pENkfDcD+IQndrbtuzWg=";
+      rev = "8a980683df9acbcb82dc3385fc7eb8cce4ed840f";
+      hash = "sha256-i60ypUNofpqOtnmrpkNA3j7iDEYQMtDSuSzTw4V/X3s=";
     };
 
+    # patches = [
+    #   (fetchpatch {
+    #     url = "https://github.com/onnx/onnx/pull/5119.patch";
+    #     hash = "sha256-FGLq1sLO7U+pCCPXGGLN+UcH6NjarxoSBl8UDtb5UBs=";
+    #   })
+    #   (fetchpatch {
+    #     url = "https://github.com/onnx/onnx/pull/5196.patch";
+    #     hash = "sha256-VDmhB3nNP1mPNNuBszvVTTq3appM7msA+K6WRK1Tf6Y=";
+    #   })
+    # ];
+
     doCheck = true;
 
     nativeBuildInputs = [
@@ -49,6 +63,13 @@ in
       # pybind11
     ];
 
+    # Though abseil-cpp is a propagatedBuildInput of protobuf, Nix doesn't see it here.
+    # Moving protobuf to buildInputs fixes this, but then we have protobuf in the runtime
+    # environment, which we don't want (it is a build-time dependency only).
+    buildInputs = [
+      protobuf.abseil-cpp
+    ];
+
     # propagatedBuildInputs = [
     #   protobuf
     #   numpy
@@ -62,6 +83,17 @@ in
     #   tabulate
     # ];
 
+    # patches = [
+    #   (fetchpatch {
+    #     url = "https://github.com/onnx/onnx/pull/5196.patch";
+    #     hash = "sha256-VDmhB3nNP1mPNNuBszvVTTq3appM7msA+K6WRK1Tf6Y=";
+    #   })
+    #   (fetchpatch {
+    #     url = "https://github.com/onnx/onnx/pull/5355.patch";
+    #     hash = "sha256-WFcqodTydsllL4hJvKQ95D2xHNmWw7Jjwgg67a/UbZc=";
+    #   })
+    # ];
+
     postPatch = ''
       chmod +x tools/protoc-gen-mypy.sh.in
       patchShebangs tools/protoc-gen-mypy.sh.in
@@ -79,6 +111,7 @@ in
     cmakeFlags = [
       "-DBUILD_SHARED_LIBS=${setBuildSharedLibrary buildSharedLibs}"
       "-DCMAKE_INSTALL_LIBDIR=lib"
+      "-DCMAKE_CXX_STANDARD=17" # required by abseil-cpp; bump when abseil-cpp does
       "-DONNX_USE_PROTOBUF_SHARED_LIBS=ON"
       "-DONNX_BUILD_TESTS=ON"
       "-Dgoogletest_STATIC_LIBRARIES=${gtestStatic}/lib/libgtest.a"
