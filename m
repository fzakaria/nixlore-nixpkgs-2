From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bazel_8: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:41:37 +0000
Message-ID: <601494.patch.ab3f79720ed8@nixpkgs.nixlore.dev>
In-Reply-To: <601494@nixpkgs.nixlore.dev>
References: <601494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601494/commits/ab3f79720ed8ceae4a5174b6295d0abacf6b2f19
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_8/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
index 5e70ea63142d..5e0e12a9e7d7 100644
--- a/pkgs/by-name/ba/bazel_8/package.nix
+++ b/pkgs/by-name/ba/bazel_8/package.nix
@@ -14,6 +14,7 @@
   zip,
   unzip,
   bash,
+  bashNonInteractive,
   coreutils,
   which,
   gawk,
@@ -236,6 +237,9 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     jdk_headless
@@ -251,6 +255,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) stdenv.cc
   ++ lib.optional (stdenv.hostPlatform.isDarwin) cctools.libtool;
 
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/bazel
+  ];
+
   buildPhase = ''
     runHook preBuild
     export HOME=$(mktemp -d)
