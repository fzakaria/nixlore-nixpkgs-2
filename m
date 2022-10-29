From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oni2: python2 -> python3Minimal
Date: Sat, 29 Oct 2022 07:38:21 +0000
Message-ID: <198417.patch.7089a1cbe811@nixpkgs.nixlore.dev>
In-Reply-To: <198417@nixpkgs.nixlore.dev>
References: <198417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198417/commits/7089a1cbe8112e55d8561f837a0e993ef0f5339b
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchDeps was failing because node-gyp requires at least python3.7.

The build is still failing after this due to a C error, but the
dependencies at least install successfully now.

Since oni2 doesn't mention python2 as a build dependency, i updated the
version in both places, to minimize the dependencies.
---
 pkgs/applications/editors/oni2/common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
index 6cd4ddca4a18..4b379cfa75a6 100644
--- a/pkgs/applications/editors/oni2/common.nix
+++ b/pkgs/applications/editors/oni2/common.nix
@@ -4,8 +4,8 @@
 , ripgrep, fontconfig, libGL, libGLU, ncurses, acl, harfbuzz, libjpeg, expat
 , icu58, libpng
 # Build
-, jq, perl, makeWrapper, bash, which, nasm, python2, gn, ninja, cmake, clang
-, fixup_yarn_lock, callPackage }:
+, jq, perl, makeWrapper, bash, which, nasm, python3Minimal, gn, ninja, cmake
+, clang, fixup_yarn_lock, callPackage }:
 
 { variant, version, rev, sha256, fetchDepsSha256, license }:
 
@@ -31,7 +31,7 @@ let
       gitMinimal
       curlMinimal
       cacert
-      python2
+      python3Minimal
       perl
       unzip
       yarn
@@ -98,7 +98,7 @@ in stdenv.mkDerivation (rec {
     perl
     which
     nasm
-    python2
+    python3Minimal
     gn
     ninja
     cmake
