From: "Bas Alberts" <bas@anti.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update codeql to version 2.11.4, fix java paths
Date: Wed, 07 Dec 2022 02:30:19 +0000
Message-ID: <204913.patch.ccea03e89cd6@nixpkgs.nixlore.dev>
In-Reply-To: <204913@nixpkgs.nixlore.dev>
References: <204913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204913/commits/ccea03e89cd63aec05f8c47acc77bff5ef100d90
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is both a functionality fix and a version update. The current
package is broken beyond the superficial use cases of the codeql
cli package. The current package does NOT allow you to create
databases because it does not account for the language extractors
and how they are invoked.

Many of the codeql extractors use CODEQL_DIST + CODEQL_PLATFORM to
resolve java home, so to be able to create databases, we want to make
sure that they point somewhere sane/usable since we can not autopatch
the codeql packaged java dist, but we DO want to patch the extractors
as well as the builders which are ELF binaries for the most part.

This commit replaces the embedded codeql java interpreter, which is
not NixOS compatible, with the NixOS jdk11 version entirely via a
symlink in the codeql operating environment.
---
 .../tools/analysis/codeql/default.nix         | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 27f758f39b5a..14dc64132b05 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl }:
+{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl, autoPatchelfHook }:
 
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.11.0";
+  version = "2.11.4";
 
   dontConfigure = true;
   dontBuild = true;
@@ -10,9 +10,12 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
-    sha256 = "sha256-nY31/coUnBNkKg10SOd64sBBkV44g+eIXyKIrPq1IWU=";
+    sha256 = "sha256-XOWB0kgulgPZWaT0eWBjUsn/RQEtnx3aEeHG63Rmoj8=";
   };
 
+  # needed until codeql/csharp/tools/linux64/libcoreclrtraceptprovider.so updates its liblttng-ust dependency from liblttng-ust.so.0 to liblttng-ust.so.1
+  autoPatchelfIgnoreMissingDeps=true;
+
   nativeBuildInputs = [
     zlib
     xorg.libX11
@@ -24,6 +27,7 @@ stdenv.mkDerivation rec {
     jdk11
     stdenv.cc.cc.lib
     curl
+    autoPatchelfHook
   ];
 
   installPhase = ''
@@ -34,7 +38,14 @@ stdenv.mkDerivation rec {
 
     ln -sf $out/codeql/tools/linux64/lib64trace.so $out/codeql/tools/linux64/libtrace.so
 
-    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java%\${jdk11}%g' $out/codeql/codeql
+    # many of the codeql extractors use CODEQL_DIST + CODEQL_PLATFORM to
+    # resolve java home, so to be able to create databases, we want to make
+    # sure that they point somewhere sane/usable since we can not autopatch
+    # the codeql packaged java dist, but we DO want to patch the extractors
+    # as well as the builders which are ELF binaries for the most part
+
+    rm -rf $out/codeql/tools/linux64/java
+    ln -s ${jdk11} $out/codeql/tools/linux64/java
 
     ln -s $out/codeql/codeql $out/bin/
   '';
