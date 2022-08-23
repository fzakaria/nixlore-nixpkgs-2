From: "timothy" <git@timothyklim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: 5.2.0 -> 5.3.0
Date: Tue, 23 Aug 2022 02:25:51 +0000
Message-ID: <187943.patch.c3217a8cc9c8@nixpkgs.nixlore.dev>
In-Reply-To: <187943@nixpkgs.nixlore.dev>
References: <187943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187943/commits/c3217a8cc9c82c95fe7bbee993d963b9fd7845b7
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/default.nix         | 7 +++++--
 pkgs/development/python-modules/tensorflow/default.nix     | 4 ++--
 pkgs/development/tools/bazel-watcher/default.nix           | 2 +-
 .../tools/build-managers/bazel/bazel_5/default.nix         | 4 ++--
 4 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index eee432f71853..9be9d39a4af9 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -226,9 +226,12 @@ let
     fetchAttrs = {
       sha256 =
         if cudaSupport then
-          "sha256-Ald+vplRx/DDG/7TfHAqD4Gktb1BGnf7FSCCJzSI0eo="
+          "sha256-NDcfTvUQFsX7OUWUQ4/DY9Kelx5L+P+3RmEpLsK0Fls="
         else
-          "sha256-eK5IjTAncDarkWYKnXrEo7kw7J7iOH7in2L2GabnFYo=";
+          if stdenv.isDarwin then
+            "sha256:1vw39h9lnc5a0dfg2sdknz1rvfdyrm6z3lnay9jm2p1zi51nsz5y"
+          else
+            "sha256-txQvvRrPcl72VM9dAzwWRJhfJTJlXxUKfGsYuER3/Uc=";
     };
 
     buildAttrs = {
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 338affcbf156..a0cc3e63e00d 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -369,13 +369,13 @@ let
     fetchAttrs = {
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "sha256-KtVReqHL3zxE8TPrqIerSOt59Mgke/ftoFZKMzgX/u8="
+        "sha256-+kJKPJ5SW38ORsRgeY8786s5lDOnOayC3k0p5pO9b1g="
       else
         if stdenv.isDarwin then
           # FIXME: this checksum is currently wrong, since the tensorflow dependency fetch is broken on darwin
           "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr0="
         else
-          "sha256-zH3xNFEU2JR0Ww8bpD4mCiorGtao0WVPP4vklVMgS4A=";
+          "sha256-igNmTDZ6tx+P/sVswNDTkqfO3ZKUVkVW2+gOzCE8YFQ=";
     };
 
     buildAttrs = {
diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index 816326489d8c..660d665b36e4 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -81,7 +81,7 @@ buildBazelPackage rec {
       rm -rf $bazelOut/external/com_google_protobuf
     '';
 
-    sha256 = "sha256-R+Hc9ldYcKgAXETKr2+Hk7IrjJ93WkrjyJ1SQRoM9V4=";
+    sha256 = "sha256-38vVQ8eCQY1gmeRhmjgfJdSmmC2MyrLQSJaSLu+rCqo=";
   };
 
   buildAttrs = {
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
index 0c06d6128317..e43a201871f5 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
@@ -26,12 +26,12 @@
 }:
 
 let
-  version = "5.2.0";
+  version = "5.3.0";
   sourceRoot = ".";
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    sha256 = "sha256-ggqU27FAce1tjCZs8MCA7LJlpe6mUwdXlInEZiwtWCo=";
+    sha256 = "7oAUkf8Ow6ViQiMioDPJr+iAm2QZnkqUx0M9ThTmuSE=";
   };
 
   # Update with `eval $(nix-build -A bazel_5.updater)`,
