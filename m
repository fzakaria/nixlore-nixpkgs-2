From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazel_9: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:41:38 +0000
Message-ID: <601494.patch.6a1af5c31b61@nixpkgs.nixlore.dev>
In-Reply-To: <601494@nixpkgs.nixlore.dev>
References: <601494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601494/commits/6a1af5c31b61c8d8c9061617f17934db16659e73
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_9/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 7e52c35d6ed1..37a334d3f8ca 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -12,6 +12,7 @@
   zip,
   unzip,
   bash,
+  bashNonInteractive,
   coreutils,
   which,
   gawk,
@@ -232,6 +233,9 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     jdk_headless
@@ -247,6 +251,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) stdenv.cc
   ++ lib.optional (stdenv.hostPlatform.isDarwin) cctools.libtool;
 
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/bazel
+  ];
+
   buildPhase = ''
     runHook preBuild
     export HOME=$(mktemp -d)
