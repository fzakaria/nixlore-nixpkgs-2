From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeql: 2.8.5 -> 2.10.0
Date: Sun, 10 Jul 2022 12:47:12 +0000
Message-ID: <180984.patch.50e68e5f4309@nixpkgs.nixlore.dev>
In-Reply-To: <180984@nixpkgs.nixlore.dev>
References: <180984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180984/commits/50e68e5f4309654302c4cb6718333a72e10d585e
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/codeql/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 22bfbcae9181..7fdbb22099e4 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.8.5";
+  version = "2.10.0";
 
   dontConfigure = true;
   dontBuild = true;
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
-    sha256 = "sha256-HZJBqm196RgWR/14mfrLYQlU+4W3t0b4TXme04XkfKw=";
+    sha256 = "sha256-kKQsPxyAdtCDV8x6Upl2e3NUzB7I8gMBogPyCfEMLMU=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,11 @@ stdenv.mkDerivation rec {
 
     ln -sf $out/codeql/tools/linux64/lib64trace.so $out/codeql/tools/linux64/libtrace.so
 
-    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java%\${jdk11}%g' $out/codeql/codeql
+    # Many extractors use CODEQL_DIST + CODEQL_PLATFORM to resolve Java home
+    for path in $out/codeql/tools/{linux,osx}64/java{,-aarch64}; do
+      rm -rf "$path"
+      ln -s ${jdk11} "$path"
+    done
 
     ln -s $out/codeql/codeql $out/bin/
   '';
