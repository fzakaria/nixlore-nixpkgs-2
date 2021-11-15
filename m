From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchurl: Add support for URLs with spaces + test
Date: Mon, 15 Nov 2021 10:55:39 +0000
Message-ID: <146118.patch.ca893a86f427@nixpkgs.nixlore.dev>
In-Reply-To: <146118@nixpkgs.nixlore.dev>
References: <146118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146118/commits/ca893a86f42764240ba78f43d8441f1b7571451d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh         | 18 +++++++++++-------
 pkgs/build-support/fetchurl/default.nix        |  6 ++++--
 .../fetchurl/test-urls-with-spaces.nix         | 11 +++++++++++
 pkgs/test/default.nix                          |  2 ++
 4 files changed, 28 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/build-support/fetchurl/test-urls-with-spaces.nix

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 5b04a702aff4..47450c076a64 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 source $stdenv/setup
 
 source $mirrorsFile
@@ -102,10 +103,14 @@ tryHashedMirrors() {
 # URL list may contain ?. No glob expansion for that, please
 set -o noglob
 
-urls2=
-for url in $urls; do
+# Convert the newline-separated list to an array
+IFS=$'\n' read -r -a urls_ <<< "${urls}"
+urls=("${urls_[@]}")
+
+urls2=()
+for url in "${urls[@]}"; do
     if test "${url:0:9}" != "mirror://"; then
-        urls2="$urls2 $url"
+        urls2+=("$url")
     else
         url2="${url:9}"; echo "${url2/\// }" > split; read site fileName < split
         #varName="mirror_$site"
@@ -120,18 +125,17 @@ for url in $urls; do
             if test -n "${!varName}"; then mirrors="${!varName}"; fi
 
             for url3 in $mirrors; do
-                urls2="$urls2 $url3$fileName";
+                urls2+=("$url3$fileName")
             done
         fi
     fi
 done
-urls="$urls2"
 
 # Restore globbing settings
 set +o noglob
 
 if test -n "$showURLs"; then
-    echo "$urls" > $out
+    echo "${urls2[*]}" > "$out"
     exit 0
 fi
 
@@ -143,7 +147,7 @@ fi
 set -o noglob
 
 success=
-for url in $urls; do
+for url in "${urls2[@]}"; do
     if [ -z "$postFetch" ]; then
        case "$url" in
            https://github.com/*/archive/*)
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8ce69a7f1878..0280f6f645b4 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -118,19 +118,21 @@ let
     else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
     else if cacert != null then { outputHashAlgo = "sha256"; outputHash = ""; }
     else throw "fetchurl requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
+
+  escapeUrl = builtins.replaceStrings [ " " ] [ "%20" ];
 in
 
 stdenvNoCC.mkDerivation {
   name =
     if showURLs then "urls"
     else if name != "" then name
-    else baseNameOf (toString (builtins.head urls_));
+    else escapeUrl (baseNameOf (toString (builtins.head urls_)));
 
   builder = ./builder.sh;
 
   nativeBuildInputs = [ curl ];
 
-  urls = urls_;
+  urls = lib.concatMapStringsSep "\n" escapeUrl urls_;
 
   # If set, prefer the content-addressable mirrors
   # (http://tarballs.nixos.org) over the original URLs.
diff --git a/pkgs/build-support/fetchurl/test-urls-with-spaces.nix b/pkgs/build-support/fetchurl/test-urls-with-spaces.nix
new file mode 100644
index 000000000000..1bea0bd44ff5
--- /dev/null
+++ b/pkgs/build-support/fetchurl/test-urls-with-spaces.nix
@@ -0,0 +1,11 @@
+{ fetchurl, invalidateFetcherByDrvHash, writeTextFile }:
+
+invalidateFetcherByDrvHash fetchurl {
+  name = "test";
+  url = "file://" + (writeTextFile {
+    name = "derivation-with-a-file-with-spaces";
+    text = "this is some content";
+    destination = "/file with spaces";
+  }) + "/file with spaces";
+  sha256 = "sha256:1jk4zjmgab4yh5ifzfnz43sapiv5mifjdblasid4z8vm0wqr6f9p";
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index e3ef7839c4b4..1ceb796aa0d6 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -61,5 +61,7 @@ with pkgs;
 
   writers = callPackage ../build-support/writers/test.nix {};
 
+  fetchurlWithSpaces = callPackage ../build-support/fetchurl/test-urls-with-spaces.nix;
+
   dhall = callPackage ./dhall { };
 }
