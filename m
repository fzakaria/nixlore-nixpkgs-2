From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.vadimcn.vscode-lldb: remove broken update script
Date: Tue, 01 Aug 2023 21:59:40 +0000
Message-ID: <246652.patch.daaa8666869a@nixpkgs.nixlore.dev>
In-Reply-To: <246652@nixpkgs.nixlore.dev>
References: <246652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246652/commits/daaa8666869af787a5b61ae0a71d1558b263a8df
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vadimcn.vscode-lldb/default.nix           |  1 -
 .../extensions/vadimcn.vscode-lldb/update.sh  | 47 -------------------
 2 files changed, 48 deletions(-)
 delete mode 100755 pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
index 93b08245bf62..6caf802be45f 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
@@ -124,7 +124,6 @@ in stdenv.mkDerivation {
 
   passthru = {
     inherit lldb adapter;
-    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
deleted file mode 100755
index c6cce01e6d3a..000000000000
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
+++ /dev/null
@@ -1,47 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell ../../update-shell.nix -i bash -p nix-prefetch-github prefetch-npm-deps
-
-set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-echo "
-FIXME: This script doesn't update patched lldb. Please manually check branches
-of https://github.com/vadimcn/llvm-project and update lldb with correct version of LLVM.
-"
-
-# Ideally, nixpkgs points to default.nix file of Nixpkgs official tree
-nixpkgs=../../../../../..
-nixFile=./default.nix
-owner=vadimcn
-repo=vscode-lldb
-version="$1"
-if [[ $# -ne 1 ]]; then
-    # no version specified, find the newest one
-    version=$(
-        curl -sL "https://api.github.com/repos/$owner/$repo/releases" |
-        jq 'map(select(.prerelease | not)) | .[0].tag_name' --raw-output |
-        sed 's/[\"v]//'
-    )
-fi
-old_version=$(sed -nE 's/.*\bversion = "(.*)".*/\1/p' ./default.nix)
-if grep -q 'cargoHash = ""' ./default.nix; then
-    old_version='broken'
-fi
-if [[ "$version" == "$old_version" ]]; then
-    echo "Up to date: $version"
-fi
-echo "$old_version -> $version"
-
-# update hashes
-sed -E 's/\bversion = ".*?"/version = "'$version'"/' --in-place "$nixFile"
-srcHash=$(nix-prefetch-github vadimcn vscode-lldb --rev "v$version" | jq --raw-output .hash)
-sed -E 's#\bhash = ".*?"#hash = "'$srcHash'"#' --in-place "$nixFile"
-cargoHash=$(nix-prefetch "{ sha256 }: (import $nixpkgs {}).vscode-extensions.vadimcn.vscode-lldb.adapter.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
-sed -E 's#\bcargoHash = ".*?"#cargoHash = "'$cargoHash'"#' --in-place "$nixFile"
-
-pushd $TMPDIR
-curl -LO https://raw.githubusercontent.com/$owner/$repo/v${version}/package-lock.json
-npmDepsHash=$(prefetch-npm-deps ./package-lock.json)
-popd
-sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'$npmDepsHash'"#' --in-place "$nixFile"
-
