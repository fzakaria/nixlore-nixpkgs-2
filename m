From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] WIP v2
Date: Thu, 11 Aug 2022 13:35:09 +0000
Message-ID: <186106.patch.fff3c3b7a74d@nixpkgs.nixlore.dev>
In-Reply-To: <186106@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106/commits/fff3c3b7a74d57fcdd0720e1c21c592d937d45fe
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_6/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
index e5b0acbe3d81..4f0e83b441b5 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
@@ -52,9 +52,10 @@ let
       srcs.io_bazel_rules_sass
       srcs.platforms
       srcs.remote_java_tools_for_testing
-      srcs.remote_java_tools_linux
+      #srcs.remote_java_tools_linux
+      #srcs."java_tools_linux-v11.8.zip"
+      #srcs."java_tools-v11.8.zip"
       srcs."coverage_output_generator-v2.6.zip"
-      srcs."java_tools_linux-v11.8.zip"
       srcs.build_bazel_rules_nodejs
       srcs."android_tools_pkg-0.26.0.tar.gz"
       srcs."zulu11.56.19-ca-jdk11.0.15-linux_x64.tar.gz"
@@ -451,6 +452,7 @@ stdenv.mkDerivation rec {
       # Limit the resources Bazel is allowed to use during the build to 1/2 the
       # available RAM and 3/4 the available CPU cores. This should help avoid
       # overwhelming the build machine.
+      build --toolchain_resolution_debug=".*"
       build --local_ram_resources=HOST_RAM*.5
       build --local_cpu_resources=HOST_CPUS*.75
 
