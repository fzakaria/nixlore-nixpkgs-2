From: "Albert Lloveras" <albert.l@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] PR feedback
Date: Tue, 10 Jan 2023 23:26:13 +0000
Message-ID: <210121.patch.e2b23eed616b@nixpkgs.nixlore.dev>
In-Reply-To: <210121@nixpkgs.nixlore.dev>
References: <210121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210121/commits/e2b23eed616bd94732903ee5e3a1d121eea90fc0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc66db939a67a6778b4ae1c8d8b993f7db6eb049)
---
 .../tools/build-managers/bazel/bazel_6/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index e6d45596ea11..6f86be80f9a9 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -41,7 +41,7 @@ let
     let
       srcs = lib.importJSON ./src-deps.json;
       toFetchurl = d: lib.attrsets.nameValuePair d.name (fetchurl {
-        urls = d.urls;
+        urls = d.urls or [d.url];
         sha256 = d.sha256;
       });
     in builtins.listToAttrs (map toFetchurl [
@@ -54,8 +54,8 @@ let
       srcs.remote_java_tools_for_testing
       srcs."coverage_output_generator-v2.6.zip"
       srcs.build_bazel_rules_nodejs
-      srcs."android_tools_pkg-0.27.0.tar.gz"
-      srcs."zulu11.56.19-ca-jdk11.0.15-linux_x64.tar.gz"
+      srcs.android_tools_for_testing
+      srcs.openjdk_linux_vanilla
       srcs.bazel_toolchains
       srcs.com_github_grpc_grpc
       srcs.upb
@@ -69,9 +69,9 @@ let
       srcs.com_google_absl
       srcs.com_googlesource_code_re2
       srcs.com_github_cares_cares
-      srcs."4694024279bdac52b77e22dc87808bd0fd732b69.tar.gz"
-      srcs."2f9af297c84c55c8b871ba4495e01ade42476c92.tar.gz"
-      srcs."bazel-gazelle-v0.24.0.tar.gz"
+      srcs.com_envoyproxy_protoc_gen_validate
+      srcs.com_google_googleapis
+      srcs.bazel_gazelle
     ]);
 
   distDir = runCommand "bazel-deps" {} ''
