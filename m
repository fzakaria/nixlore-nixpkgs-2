From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netease-music-tui: fix Cargo.lock update script
Date: Wed, 22 Feb 2023 02:02:32 +0000
Message-ID: <217611.patch.73b03b8c0ea0@nixpkgs.nixlore.dev>
In-Reply-To: <217611@nixpkgs.nixlore.dev>
References: <217611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217611/commits/73b03b8c0ea0c9580c20c6be08729181abb9e410
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netease-music-tui/update-cargo-lock.sh      | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)
 mode change 100644 => 100755 pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh

diff --git a/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh b/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh
old mode 100644
new mode 100755
index b7ca4216ace5..dc8a1bf3e468
--- a/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh
+++ b/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh
@@ -1,20 +1,17 @@
-#!nix-shell
+#!/usr/bin/env nix-shell
 #!nix-shell -i bash -p coreutils gnugrep git cargo
 
 # This updates cargo-lock.patch for the netease-music-tui version listed in
 # default.nix.
 
-set -eu -o verbose
+set -euo pipefail
 
-here=$PWD
-version=$(cat default.nix | grep '^  version = "' | cut -d '"' -f 2)
+here=$(dirname "$0")
+version=$(grep '^  version = "' "$here/default.nix" | cut -d '"' -f 2)
 checkout=$(mktemp -d)
-git clone -b "$version" --depth=1 https://github.com/betta-cyber/netease-music-tui "$checkout"
-cd "$checkout"
+git clone -b "v$version" --depth=1 https://github.com/betta-cyber/netease-music-tui "$checkout"
 
-cargo generate-lockfile
-git add -f Cargo.lock
-git diff HEAD -- Cargo.lock > "$here"/cargo-lock.patch
+cargo generate-lockfile --manifest-path "$checkout/Cargo.toml"
+cp "$checkout/Cargo.lock" "$here"
 
-cd "$here"
 rm -rf "$checkout"
