From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gprbuild: make relocatable build configurable
Date: Fri, 03 Feb 2023 23:34:28 +0000
Message-ID: <214432.patch.1111ef0352b2@nixpkgs.nixlore.dev>
In-Reply-To: <214432@nixpkgs.nixlore.dev>
References: <214432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214432/commits/1111ef0352b20005ca009a99ae69059896dee14f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How static it gets with enableShared and a regular stdenv, depends on
the build system in the end – the gprbuild executable should be linked
statically in any case.
---
 pkgs/development/tools/build-managers/gprbuild/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gprbuild/default.nix b/pkgs/development/tools/build-managers/gprbuild/default.nix
index 3155151ae0f8..b66944506542 100644
--- a/pkgs/development/tools/build-managers/gprbuild/default.nix
+++ b/pkgs/development/tools/build-managers/gprbuild/default.nix
@@ -6,6 +6,7 @@
 , which
 , gnat
 , xmlada
+, enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
 stdenv.mkDerivation {
@@ -32,17 +33,17 @@ stdenv.mkDerivation {
   ];
 
   makeFlags = [
-    "ENABLE_SHARED=${if stdenv.hostPlatform.isStatic then "no" else "yes"}"
+    "ENABLE_SHARED=${if enableShared then "yes" else "no"}"
     "PROCESSORS=$(NIX_BUILD_CORES)"
     # confusingly, for gprbuild --target is autoconf --host
     "TARGET=${stdenv.hostPlatform.config}"
     "prefix=${placeholder "out"}"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
+  ] ++ lib.optionals enableShared [
     "LIBRARY_TYPE=relocatable"
   ];
 
   # Fixes gprbuild being linked statically always
-  patches = lib.optional (!stdenv.hostPlatform.isStatic) (fetchpatch {
+  patches = lib.optional enableShared (fetchpatch {
     name = "gprbuild-relocatable-build.patch";
     url = "https://aur.archlinux.org/cgit/aur.git/plain/relocatable-build.patch?h=gprbuild&id=1d4e8a5cb982e79135a0aaa3ef87654bed1fe4f0";
     sha256 = "1r3xsp1pk9h666mm8mdravkybmd5gv2f751x2ffb1kxnwq1rwiyn";
