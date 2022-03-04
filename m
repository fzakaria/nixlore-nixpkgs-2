From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow: Fix mklSupport
Date: Fri, 04 Mar 2022 12:39:00 +0000
Message-ID: <162763.patch.51a96f9b4176@nixpkgs.nixlore.dev>
In-Reply-To: <162763@nixpkgs.nixlore.dev>
References: <162763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162763/commits/51a96f9b417642a63cdb7b491a8cc95397ddb9b0
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like cudaSupport, mklSupport affects the dependencies that need to
be fetched. Using bazelFlags rather than bazelBuildFlags to specify
--config=mkl ensures these dependencies are fetched. This increases the
number of permutations for deps hash. Luckily, the deps don't take as
long to build and hash as tensorflow itself. I've also added a parameter
that allows a user to override the hash more easily in case they want to
use a feature set we're not aware of.
---
 .../python-modules/tensorflow/default.nix     | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index a549fe393b9c..695f932f1d19 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -27,6 +27,9 @@
 , fmaSupport   ? stdenv.hostPlatform.fmaSupport
 # Darwin deps
 , Foundation, Security, cctools, llvmPackages_11
+# Override fetchAttrs. For example, fetchAttrs.sha256 may need to be overridden
+# when supported features change.
+, fetchAttrs ? { }
 }:
 
 let
@@ -360,8 +363,9 @@ let
 
       # workaround for https://github.com/bazelbuild/bazel/issues/15359
       "--spawn_strategy=sandboxed"
-    ]
-    ++ lib.optionals (mklSupport) [ "--config=mkl" ];
+    ];
+
+    bazelFlags = lib.optionals (mklSupport) [ "--config=mkl" ];
 
     bazelTarget = "//tensorflow/tools/pip_package:build_pip_package //tensorflow/tools/lib_package:libtensorflow";
 
@@ -371,14 +375,19 @@ let
 
     fetchAttrs = {
       sha256 = {
-      x86_64-linux = if cudaSupport
-        then "sha256-SudzMTxfifKJJso6haCgOD2dXeAhYSXHA2nzq1ErTHg="
-        else "sha256-bwZwK24DlUevN5gIdKmBkq1dJpn0i2H4hq+IN77BzjE=";
+      x86_64-linux = if cudaSupport && mklSupport then
+        "sha256-BwKp4U60RJie+Xx8wmUppHrGrzDAdG/A3sdIzxHo+0A="
+      else if cudaSupport then
+        "sha256-SudzMTxfifKJJso6haCgOD2dXeAhYSXHA2nzq1ErTHg="
+      else if mklSupport then
+        "sha256-gGAAPbD/yQREThRHWAJYqYs9+RO6EDlbwpX+GwTtpus="
+      else
+        "sha256-bwZwK24DlUevN5gIdKmBkq1dJpn0i2H4hq+IN77BzjE=";
       aarch64-linux = "sha256-ZbCNZSHF9of+KGTNEqFdKQ44MVNto/rTyo2XEsKXISg=";
       x86_64-darwin = "sha256-ZfZQjLdqo8VVlfKfkdolvSHQvKe4IbQSLc/4cNzHr3E=";
       aarch64-darwin = "sha256-u+ODHAZDlGe06PUWId4sNKyl60vhAPMd01jMm2EvN8E=";
       }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-    };
+    } // fetchAttrs;
 
     buildAttrs = {
       outputs = [ "out" "python" ];
