From: "Yves-Stan Le Cornec" <yves.stan.lecornec@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bazel_4: wraps bazel to add default runtime dependencies to PATH
Date: Mon, 13 Jun 2022 11:26:55 +0000
Message-ID: <177507.patch.14dcb2c92930@nixpkgs.nixlore.dev>
In-Reply-To: <177507@nixpkgs.nixlore.dev>
References: <177507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177507/commits/14dcb2c929304b1c6d9c36ea38f3b0ad72750f4f
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel requires basic runtime dependencies in the PATH for repository rules and genrules. When `which` is missing in particular, it can lead to misleading error messages.
---
 pkgs/development/tools/build-managers/bazel/bazel_4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
index 56a4d5b3b5a0..3b492848fc15 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
@@ -591,6 +591,7 @@ stdenv.mkDerivation rec {
     # The binary _must_ exist with this naming if your project contains a .bazelversion
     # file.
     cp ./bazel_src/scripts/packages/bazel.sh $out/bin/bazel
+    wrapProgram $out/bin/bazel $wrapperfile --suffix PATH : ${defaultShellPath}
     mv ./bazel_src/output/bazel $out/bin/bazel-${version}-${system}-${arch}
 
     mkdir $out/share
