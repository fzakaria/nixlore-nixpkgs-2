From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow v2 fails to build
Date: Mon, 21 Sep 2020 12:56:44 +0000
Message-ID: <90025.c696096045@nixpkgs.nixlore.dev>
In-Reply-To: <90025@nixpkgs.nixlore.dev>
References: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025#issuecomment-696096045
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand, the change is overriding the protobuf version in the grpcio and tensorflow packages to be protobuf3.9?

This patch should fix it, didn't verify it tho


```patch
diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
index 945896dda01..63ef3109c39 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
@@ -8,6 +8,7 @@
 , futures
 , absl-py
 , google-auth-oauthlib
+, protobuf3_9
 }:
 
 # tensorflow/tensorboard is built from a downloaded wheel, because
@@ -34,9 +35,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     werkzeug
-    protobuf
+    (protobuf.override({ protobuf = protobuf3_9; }))
     markdown
-    grpcio
+    (grpcio.override({ protobuf = protobuf3_9; }))
     absl-py
     google-auth-oauthlib
     # not declared in install_requires, but used at runtime
diff --git a/pkgs/development/python-modules/tensorflow/2/bin.nix b/pkgs/development/python-modules/tensorflow/2/bin.nix
index acb5f473ec9..4b9d6ec6c46 100644
--- a/pkgs/development/python-modules/tensorflow/2/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/2/bin.nix
@@ -64,11 +64,11 @@ in buildPythonPackage {
   in fetchurl packages.${key};
 
   propagatedBuildInputs = [
-    protobuf
+    (protobuf.override({ protobuf = protobuf3_9; }))
     numpy
     scipy
     termcolor
-    grpcio
+    (grpcio.override({ protobuf = protobuf3_9; }))
     six
     astor
     absl-py
diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
index eedd6e6d0df..f8b825aa545 100644
--- a/pkgs/development/python-modules/tensorflow/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow/2/default.nix
@@ -6,6 +6,7 @@
 , numpy, tensorflow-tensorboard_2, backports_weakref, mock, enum34, absl-py
 , future, setuptools, wheel, keras-preprocessing, keras-applications, google-pasta
 , functools32
+, protobuf3_9
 , opt-einsum
 , termcolor, grpcio, six, wrapt, protobuf, tensorflow-estimator_2
 # Common deps
@@ -371,11 +372,11 @@ in buildPythonPackage {
     keras-preprocessing
     numpy
     six
-    protobuf
+    (protobuf.override({ protobuf = protobuf3_9; }))
     tensorflow-estimator_2
     termcolor
     wrapt
-    grpcio
+    (grpcio.override({ protobuf = protobuf3_9; }))
     opt-einsum
   ] ++ lib.optionals (!isPy3k) [
     mock
```
