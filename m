From: "Bas Alberts" <bas@anti.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] codeql: 2.8.2 -> 2.8.5
Date: Thu, 14 Apr 2022 01:29:56 +0000
Message-ID: <168571.patch.fbfaeae53ef7@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/fbfaeae53ef73cbf5464fb01a6fe65146c3d0d5d
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update: v2.8.2 to v2.8.5
- bugfix: support codeql database creation on nixos linux64
---
 .../tools/analysis/codeql/default.nix         | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index abc2dc244746..74791b81c7ff 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.8.2";
+  version = "2.8.5";
 
   dontConfigure = true;
   dontBuild = true;
@@ -10,9 +10,12 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
-    sha256 = "sha256-F0tr4oQPgusLVCP5jSCYxl/xHbZLrVXd2FFYSJY3PPs=";
+    sha256 = "1b3wwj2x77kr9pw4ddxphpxm82b1rgx9jy7x8wb1isbxdnm434hx";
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
@@ -34,10 +38,17 @@ stdenv.mkDerivation rec {
 
     ln -sf $out/codeql/tools/linux64/lib64trace.so $out/codeql/tools/linux64/libtrace.so
 
-    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java%\${jdk11}%g' $out/codeql/codeql
+    # many of the codeql extractors use CODEQL_DIST + CODEQL_PLATFORM to
+    # resolve java home, so to be able to create databases, we want to make
+    # sure that they point somewhere sane/usable since we can not autopatch
+    # the codeql packaged java dist, but we DO want to patch the extractors
+    # as well as the builders which are ELF binaries for the most particle
+
+    rm -rf $out/codeql/tools/linux64/java
+    ln -s ${jdk11} $out/codeql/tools/linux64/java
 
     ln -s $out/codeql/codeql $out/bin/
-  '';
+    '';
 
   meta = with lib; {
     description = "Semantic code analysis engine";
