From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Fri, 15 Sep 2023 11:47:13 +0000
Message-ID: <254362.c1721143062@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1721143062
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build tensorflow on x86_64-linux with this patch.

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
```diff
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 13f5379ff195..42e20927ad26 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -106,10 +106,10 @@ let
   pythonEnv = python.withPackages (_:
     [ # python deps needed during wheel build time (not runtime, see the buildPythonPackage part for that)
       # This list can likely be shortened, but each trial takes multiple hours so won't bother for now.
-      absl-py
+      # absl-py
       astunparse
       dill
-      flatbuffers-python
+      # flatbuffers-python
       gast
       google-pasta
       grpcio
@@ -215,7 +215,7 @@ let
     # https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-libs/tensorflow
 
     nativeBuildInputs = [
-      which pythonEnv cython perl protobuf-core
+      which pythonEnv cython perl # protobuf-core
     ] ++ lib.optional cudaSupport addOpenGLRunpath;
 
     buildInputs = [
@@ -228,7 +228,7 @@ let
       boringssl
       curl
       double-conversion
-      flatbuffers-core
+      # flatbuffers-core
       giflib
       grpc
       # Necessary to fix the "`GLIBCXX_3.4.30' not found" error
@@ -267,7 +267,7 @@ let
       "boringssl"
       # Not packaged in nixpkgs
       # "com_github_googlecloudplatform_google_cloud_cpp"
-      "com_github_grpc_grpc"
+      # "com_github_grpc_grpc"
       # "com_google_protobuf"
       # ERROR: no such target '@com_google_protobuf//:well_known_types_py_pb2_genproto'
       # https://github.com/tensorflow/tensorflow/issues/60667
@@ -280,7 +280,7 @@ let
       "cython"
       "dill_archive"
       "double_conversion"
-      "flatbuffers"
+      # "flatbuffers"
       "functools32_archive"
       "gast_archive"
       "gif"
@@ -310,7 +310,7 @@ let
     # This is needed for the Nix-provided protobuf dependency to work,
     # as otherwise the rule `link_proto_files` tries to create the links
     # to `/usr/include/...` which results in build failures.
-    PROTOBUF_INCLUDE_PATH = "${protobuf-core}/include";
+    # PROTOBUF_INCLUDE_PATH = "${protobuf-core}/include";
 
     PYTHON_BIN_PATH = pythonEnv.interpreter;
 
@@ -399,7 +399,7 @@ let
       sha256 = {
       x86_64-linux = if cudaSupport
         then ""
-        else "sha256-4SAJ59bJQEjgKdDKlhOclxRIQbW2ITTPYNBbrzbDosk=";
+        else "sha256-aTqHZRNlNQv4THPO81aerHvTjYqTDT87aj2WLIyMQVw=";
       aarch64-linux = "";
       x86_64-darwin = "";
       aarch64-darwin = "";
```
However, we need more investigation to enable cudaSupport.
This issue might be helpful.
https://github.com/tensorflow/tensorflow/issues/60398
