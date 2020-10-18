From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.Theano: add pythonImportsCheck
Date: Sun, 18 Oct 2020 10:37:42 +0000
Message-ID: <100955.patch.f7b9e6a15f35@nixpkgs.nixlore.dev>
In-Reply-To: <100955@nixpkgs.nixlore.dev>
References: <100955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100955/commits/f7b9e6a15f355747c74018679ea29fc060042cd5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(modified cherry pick of commit 4a9dba6c444b0eb1933b7495dd373173f0034d55)

some tricks are required to make this work because #93560 and #97597
didn't make it into this branch, but this example shows what is required
to import theano from within a nix build environment on this branch.
---
 .../python-modules/Theano/default.nix          | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
index cc2b681e415d..a3d058b2cf46 100644
--- a/pkgs/development/python-modules/Theano/default.nix
+++ b/pkgs/development/python-modules/Theano/default.nix
@@ -10,6 +10,7 @@
 , scipy
 , six
 , libgpuarray
+, libredirect
 , cudaSupport ? false, cudatoolkit
 , cudnnSupport ? false, cudnn
 , nvidia_x11
@@ -68,9 +69,22 @@ in buildPythonPackage rec {
       --replace 'StrParam(default_dnn_base_path)' 'StrParam('\'''${cudnn}'\''')'
   '';
 
-  preCheck = ''
+  # Needs to be postFixup so it runs before pythonImportsCheck even when
+  # doCheck = false (meaning preCheck would be disabled).
+  # This branch is missing #97597 (and its predecessor #93560), meaning only
+  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
+  # imported from within a nix build environment. Therefore use libredirect
+  # to convince the wrapper we are actually accessing "/tmp".
+  postFixup = ''
     mkdir -p check-phase
     export HOME=$(pwd)/check-phase
+
+    export NIX_REDIRECTS=/tmp=$TMPDIR
+    export LD_PRELOAD=${libredirect}/lib/libredirect.so
+    export TEMP=/tmp
+    export TEMPDIR=/tmp
+    export TMP=/tmp
+    export TMPDIR=/tmp
   '';
   doCheck = false;
   # takes far too long, also throws "TypeError: sort() missing 1 required positional argument: 'a'"
@@ -81,6 +95,8 @@ in buildPythonPackage rec {
   checkInputs = [ nose ];
   propagatedBuildInputs = [ numpy numpy.blas scipy six libgpuarray_ ];
 
+  pythonImportsCheck = [ "theano" ];
+
   meta = with stdenv.lib; {
     homepage = "http://deeplearning.net/software/theano/";
     description = "A Python library for large-scale array computation";
