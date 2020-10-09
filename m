From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! cache fetches
Date: Fri, 09 Oct 2020 00:40:28 +0000
Message-ID: <100062.patch.d6cedc160313@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062/commits/d6cedc160313deb2b43dec77d7f2574c438627a7
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebrtc/process.js | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libwebrtc/process.js b/pkgs/development/libraries/libwebrtc/process.js
index 0f724b8e0241..fef9ae43a660 100644
--- a/pkgs/development/libraries/libwebrtc/process.js
+++ b/pkgs/development/libraries/libwebrtc/process.js
@@ -27,6 +27,8 @@ let outScript = [`#!/bin/nix-shell
 
 set -xeuo pipefail
 
+CACHE=/tmp
+
 write_nix() {
   NIXFILE="$1"
   shift
@@ -39,6 +41,17 @@ pipe_nix() {
   cat >> "$NIXFILE"
 }
 
+cached() {
+  FILE="$CACHE/cipd_preprocess_cache_$1"
+  shift
+  if [ ! -e "$FILE".ok ]; then
+    "$@" | tee "$FILE"
+    touch "$FILE.ok"
+  else
+    cat "$FILE"
+  fi
+}
+
 `]
 
 function append (...stuff) {
@@ -55,7 +68,7 @@ function fetchGit (outPath, url) {
   const varName = outPath.replace(/\//g, '_')
 
   const [repo, checkout] = Array.isArray(url) ? url : url.split('@')
-  append(`HASH=$(nix-prefetch-git ${repo} ${checkout} | jq -r .sha256)`)
+  append(`HASH=$(cached "${(repo + checkout).replace(/[^a-z0-9-.]/gmi, '_')}" nix-prefetch-git ${repo} ${checkout})`)
   writeNix('SRC', `${varName} = fetchgit { url = "${repo}"; rev = "${checkout}"; sha256 = "$HASH" }`)
   writeNix('CONFIGURE', `mkdir -p ${path.dirname(outPath)} && cp -rp \${${varName}} ${outPath}`)
 }
