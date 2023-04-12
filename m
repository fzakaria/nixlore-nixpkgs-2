From: "John Whitman" <jwhitman@galileo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/python: Adds workarounds for building extensions on Darwin
Date: Wed, 12 Apr 2023 20:04:48 +0000
Message-ID: <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
In-Reply-To: <225937@nixpkgs.nixlore.dev>
References: <225937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225937/commits/49024fff829ded27db105263a46755436cb17290
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 doc/languages-frameworks/python.section.md | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index f325af0641f6..38402e36c4d1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -273,6 +273,55 @@ This is particularly useful for numpy and scipy users who want to gain speed wit
 Note that using `scipy = super.scipy.override { blas = super.pkgs.mkl; };` will likely result in
 compilation issues, because scipy dependencies need to use the same blas implementation as well.
 
+##### Building packages with extensions on Darwin {#python-building-cxx-extensions-on-darwin}
+
+Building Python packages with extensions on Darwin (macOS) may fail because of
+missing C++ or OS framework libraries. The former case is because Python uses
+`clang` instead of `clang++` to compile C++ extensions (see [unixcompiler.py][
+cpython_cxx_unix_compiler]), but Nix doesn't include C++ standard libraries in
+the `clang` wrapper on Darwin. The latter case is because a package may require
+OS framework libraries. To fix either issue include C++ libraries in the
+derivation like so:
+
+```nix
+{ lib, stdenv, buildPythonPackage, darwin }:
+
+buildPythonPackage {
+  # ...
+  buildInputs = [
+    # ...
+  ] ++ lib.optionals stdenv.isDarwin [
+    # Add any Apple framework libraries your package needs, e.g.
+    darwin.apple_sdk.frameworks.IOKit
+  ];
+  # Include C++ standard library
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
+  # ...
+}
+```
+
+This technique also works when installing packages in a virtual environment
+inside of a `nix-shell`:
+
+```nix
+{ pkgs ? import <nixpkgs> {}}:
+
+with pkgs; mkShell {
+  # ...
+  buildInputs = [
+    # ...
+  ] ++ lib.optionals stdenv.isDarwin [
+    # Add any Apple framework libraries your package needs, e.g.
+    darwin.apple_sdk.frameworks.IOKit
+  ];
+  # Include C++ standard library
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
+  # ...
+}
+```
+
+[cpython_cxx_unix_compiler]: https://github.com/python/cpython/blob/71cf7c3dddd9c49ec70c1a95547f2fcd5daa7034/Tools/c-analyzer/distutils/unixccompiler.py#L51
+
 #### `buildPythonApplication` function {#buildpythonapplication-function}
 
 The [`buildPythonApplication`](#buildpythonapplication-function) function is practically the same as
