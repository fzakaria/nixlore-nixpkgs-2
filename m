From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] Revert "mimir: 2.4.0 -> 2.5.0"
Date: Thu, 22 Dec 2022 15:14:10 +0000
Message-ID: <207274.patch.6dc44378f4cf@nixpkgs.nixlore.dev>
In-Reply-To: <207274@nixpkgs.nixlore.dev>
References: <207274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207274/commits/6dc44378f4cf915c18e8ec7b77155b1c9ea2d216
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4e371517033d31305a50509004bd3a7003a26afe.

This broke the build as the source now returns 404.

The script seems also more bloat over just using `nix-update --commit --build mimir`
---
 pkgs/servers/monitoring/mimir/default.nix | 11 ++++------
 pkgs/servers/monitoring/mimir/pin.json    |  4 ----
 pkgs/servers/monitoring/mimir/update.sh   | 25 -----------------------
 3 files changed, 4 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/mimir/pin.json
 delete mode 100755 pkgs/servers/monitoring/mimir/update.sh

diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index bb7153a301a1..94ef2ad9179d 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -4,13 +4,13 @@ let
 in
 buildGoModule rec {
   pname = "mimir";
-  version = pinData.version;
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     rev = "${pname}-${version}";
     owner = "grafana";
     repo = pname;
-    sha256 = pinData.sha256;
+    sha256 = "sha256-OpQxVp4Q2+r3Tqrqw3SrBsJDU5KJqChxsuYneT0PvYQ=";
   };
 
   vendorSha256 = null;
@@ -20,11 +20,8 @@ buildGoModule rec {
     "cmd/mimirtool"
   ];
 
-  passthru = {
-    updateScript = ./update.sh;
-    tests = {
-      inherit (nixosTests) mimir;
-    };
+  passthru.tests = {
+    inherit (nixosTests) mimir;
   };
 
   ldflags = let t = "github.com/grafana/mimir/pkg/util/version";
diff --git a/pkgs/servers/monitoring/mimir/pin.json b/pkgs/servers/monitoring/mimir/pin.json
deleted file mode 100644
index 52e041745783..000000000000
--- a/pkgs/servers/monitoring/mimir/pin.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "version": "mimir-2.5.0",
-  "sha256": "sha256-lyF7ugnNEJug1Vx24ISrtENk6RoIt7H1zaCPYUZbBmM="
-}
diff --git a/pkgs/servers/monitoring/mimir/update.sh b/pkgs/servers/monitoring/mimir/update.sh
deleted file mode 100755
index 242767c2ecb2..000000000000
--- a/pkgs/servers/monitoring/mimir/update.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep
-
-# TODO set to `verbose` or `extdebug` once implemented in oil
-shopt --set xtrace
-# we need failures inside of command subs to get the correct vendorSha256
-shopt --unset inherit_errexit
-
-const directory = $(dirname $0 | xargs realpath)
-const owner = "grafana"
-const repo = "mimir"
-const latest_rev = $(curl -q https://api.github.com/repos/${owner}/${repo}/releases/latest | \
-  jq -r '.tag_name')
-const latest_version = $(echo $latest_rev | sd 'v' '')
-const current_version = $(jq -r '.version' $directory/pin.json)
-if ("$latest_version" === "$current_version") {
-  echo "$repo is already up-to-date"
-  return 0
-} else {
-  const tarball_meta = $(nix-prefetch-github $owner $repo --rev "$latest_rev")
-  const tarball_hash = "sha256-$(echo $tarball_meta | jq -r '.sha256')"
-
-  jq ".version = \"$latest_version\" | \
-      .\"sha256\" = \"$tarball_hash\"" $directory/pin.json | sponge $directory/pin.json
-}
