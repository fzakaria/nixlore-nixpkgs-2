From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] bazel_4: use --verbose_failures for the build
Date: Tue, 15 Dec 2020 22:53:51 +0000
Message-ID: <106984.patch.55a810443d97@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984/commits/55a810443d97fdc66f2b2bf80c8b6da09a84da7d
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
index 3ff0eaced3f7..c4392df7b5d6 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
@@ -465,6 +465,7 @@ stdenv.mkDerivation rec {
       build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
       build --host_javabase='@local_jdk//:jdk'
       build --host_java_toolchain='${javaToolchain}'
+      build --verbose_failures
       EOF
 
       # add the same environment vars to compile.sh
@@ -476,6 +477,7 @@ stdenv.mkDerivation rec {
           -e "/\$command \\\\$/a --host_linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt=\"-Wl,/g')\" \\\\" \
           -e "/\$command \\\\$/a --host_javabase='@local_jdk//:jdk' \\\\" \
           -e "/\$command \\\\$/a --host_java_toolchain='${javaToolchain}' \\\\" \
+          -e "/\$command \\\\$/a --verbose_failures \\\\" \
           -i scripts/bootstrap/compile.sh
 
       # This is necessary to avoid:
