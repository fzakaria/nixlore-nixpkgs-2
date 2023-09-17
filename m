From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.numpy: use pytestCheckHook
Date: Sun, 17 Sep 2023 07:47:20 +0000
Message-ID: <255607.patch.7d77a5c129c7@nixpkgs.nixlore.dev>
In-Reply-To: <255607@nixpkgs.nixlore.dev>
References: <255607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255607/commits/7d77a5c129c704d47d19dd1ba3fd410aeec52de9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/issues/255262 and a
follow-up to https://github.com/NixOS/nixpkgs/pull/251923 :

- The NOSE_EXCLUDE environment variable was removed due to being
  unneeded, as upstream uses pytest for a long time now, and that
  disabled test was removed since.
- Support parallel testing with pytest-xdist
---
 pkgs/development/python-modules/numpy/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index e571349f9ffb..3d1f9dfa5791 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -6,6 +6,7 @@
 , gfortran
 , hypothesis
 , pytestCheckHook
+, pytest-xdist
 , typing-extensions
 , blas
 , lapack
@@ -94,10 +95,14 @@ in buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    # Parallelises tests a bit
+    pytest-xdist
     hypothesis
     typing-extensions
   ];
 
+  # Getting import errors without this. A common issue in Nixpkgs, investigated
+  # at: https://github.com/NixOS/nixpkgs/issues/255262
   preCheck = ''
     cd "$out"
   '';
@@ -135,10 +140,6 @@ in buildPythonPackage rec {
     inherit cfg;
   };
 
-  # Disable test
-  # - test_large_file_support: takes a long time and can cause the machine to run out of disk space
-  NOSE_EXCLUDE="test_large_file_support";
-
   meta = {
     description = "Scientific tools for Python";
     homepage = "https://numpy.org/";
