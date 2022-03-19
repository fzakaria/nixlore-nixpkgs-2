From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go: print-hashes script
Date: Sat, 19 Mar 2022 03:18:08 +0000
Message-ID: <164813.patch.b9b1170f6c3e@nixpkgs.nixlore.dev>
In-Reply-To: <164813@nixpkgs.nixlore.dev>
References: <164813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164813/commits/b9b1170f6c3e9e312950fc7504bb2283162a0ccc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- convert to nix-shell
- shellcheck / shfmt fixes
---
 pkgs/development/compilers/go/print-hashes.sh | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/go/print-hashes.sh b/pkgs/development/compilers/go/print-hashes.sh
index f095b67c627b..ed3e62b941b8 100755
--- a/pkgs/development/compilers/go/print-hashes.sh
+++ b/pkgs/development/compilers/go/print-hashes.sh
@@ -1,15 +1,16 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq
+# shellcheck shell=bash
 set -euo pipefail
 
 BASEURL=https://go.dev/dl/
 VERSION=${1:-}
 
-if [[ -z $VERSION ]]
-then
-    echo "No version supplied"
-    exit -1
+if [[ -z ${VERSION} ]]; then
+  echo "No version supplied"
+  exit 1
 fi
 
-curl -s "${BASEURL}?mode=json&include=all" | \
-    jq '.[] | select(.version == "go'${VERSION}'")' | \
-    jq -r '.files[] | select(.kind == "archive" and (.os == "linux" or .os == "darwin")) | (.os + "-" + .arch + " = \"" + .sha256 + "\";")'
+curl -s "${BASEURL}?mode=json&include=all" |
+  jq '.[] | select(.version == "go'"${VERSION}"'")' |
+  jq -r '.files[] | select(.kind == "archive" and (.os == "linux" or .os == "darwin")) | (.os + "-" + .arch + " = \"" + .sha256 + "\";")'
