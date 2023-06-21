From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: 1.1.97.962.g24733a46 -> 1.2.13.661.ga588f749
Date: Wed, 21 Jun 2023 09:32:33 +0000
Message-ID: <238926.patch.82b412b4a489@nixpkgs.nixlore.dev>
In-Reply-To: <238926@nixpkgs.nixlore.dev>
References: <238926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238926/commits/82b412b4a489ea783b31d3ba7cf5d04442e9bc69
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change source to new archive.org artifact automated in

https://github.com/JesusMtnez/spotify-archive
---
 pkgs/applications/audio/spotify/darwin.nix    | 30 ++++---
 .../audio/spotify/update-darwin.sh            | 34 +++++++
 .../audio/spotify/update-linux.sh             | 89 +++++++++++++++++++
 pkgs/applications/audio/spotify/update.sh     | 89 -------------------
 4 files changed, 140 insertions(+), 102 deletions(-)
 create mode 100755 pkgs/applications/audio/spotify/update-darwin.sh
 create mode 100755 pkgs/applications/audio/spotify/update-linux.sh
 delete mode 100755 pkgs/applications/audio/spotify/update.sh

diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
index 7fcb3aad7167..59efddd2a330 100644
--- a/pkgs/applications/audio/spotify/darwin.nix
+++ b/pkgs/applications/audio/spotify/darwin.nix
@@ -6,21 +6,25 @@
 , lib
 }:
 
+let
+  version = "1.2.13.661.ga588f749";
+in
 stdenv.mkDerivation {
-  inherit pname;
+  inherit pname version;
 
-  version = "1.1.97.962.g24733a46";
-
-  src = if stdenv.isAarch64 then (
-    fetchurl {
-      url = "https://web.archive.org/web/20221101120432/https://download.scdn.co/SpotifyARM64.dmg";
-      sha256 = "sha256-8WDeVRgaZXuUa95PNa15Cuul95ynklBaZpuq+U1eGTU=";
-    })
-  else (
-    fetchurl {
-      url = "https://web.archive.org/web/20221101120647/https://download.scdn.co/Spotify.dmg";
-      sha256 = "sha256-uPpD8Hv70FlaSjtt9rq5ntI64agxG8+/LNEvRe4ocJ4=";
-    });
+  src =
+    if stdenv.isAarch64 then
+      (
+        fetchurl {
+          url = "https://archive.org/download/darwin-spotify-arm64/SpotifyARM64-${version}.dmg";
+          sha256 = "sha256-69JWASGgFLbQ6b6BivXHPolIMMTxwzB2rzejrnUeG+8=";
+        })
+    else
+      (
+        fetchurl {
+          url = "https://archive.org/download/darwin-spotify-amd64/SpotifyAMD64-${version}.dmg";
+          sha256 = "sha256-4nte4VPYHhcMG5ZWn6D6u2M43ipKFsKz4tZ2fbCom+8=";
+        });
 
   nativeBuildInputs = [ undmg ];
 
diff --git a/pkgs/applications/audio/spotify/update-darwin.sh b/pkgs/applications/audio/spotify/update-darwin.sh
new file mode 100755
index 000000000000..05401d701b1f
--- /dev/null
+++ b/pkgs/applications/audio/spotify/update-darwin.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq internetarchive gnused gnugrep
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+spotify_nix="$nixpkgs/pkgs/applications/audio/spotify/darwin.nix"
+
+latest_version=$(
+  ia list darwin-spotify-amd64 \
+  | grep -Eo '^SpotifyAMD64-.*\.dmg$' \
+  | sort -r | head -n1 \
+  | sed -E 's/^SpotifyAMD64-([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+\.[a-z0-9]+)\.dmg$/\1/'
+)
+
+current_version=$(
+  grep 'version\s*=' "$spotify_nix" \
+  | sed -Ene 's/.*"(.*)".*/\1/p'
+)
+
+if [[ $current_version == $latest_version ]]; then
+  echo "Spotify is already up-to-date"
+  exit 0
+fi
+
+echo "spotify: ${current_version} -> ${latest_version}"
+
+hash_amd64="$(nix --extra-experimental-features nix-command store prefetch-file --json --hash-type sha256 "https://archive.org/download/darwin-spotify-amd64/SpotifyAMD64-${latest_version}.dmg" | jq -r '.hash')"
+hash_arm64="$(nix --extra-experimental-features nix-command store prefetch-file --json --hash-type sha256 "https://archive.org/download/darwin-spotify-arm64/SpotifyARM64-${latest_version}.dmg" | jq -r '.hash')"
+
+# search-and-replace revision, hash and version
+sed --regexp-extended \
+  -e '20s/sha256\s*=\s*"[^"]*"\s*;/sha256 = "'"${hash_arm64}"'";/' \
+  -e '26s/sha256\s*=\s*"[^"]*"\s*;/sha256 = "'"${hash_amd64}"'";/' \
+  -e 's/version\s*=\s*".*"\s*;/version = "'"${latest_version}"'";/' \
+  -i "$spotify_nix"
diff --git a/pkgs/applications/audio/spotify/update-linux.sh b/pkgs/applications/audio/spotify/update-linux.sh
new file mode 100755
index 000000000000..8c466e836cd2
--- /dev/null
+++ b/pkgs/applications/audio/spotify/update-linux.sh
@@ -0,0 +1,89 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq git gnused gnugrep
+
+
+# executing this script without arguments will
+# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
+# - read the current spotify version from the current nix expression
+# - update the nix expression if the versions differ
+# - try to build the updated version, exit if that fails
+# - give instructions for upstreaming
+
+# Please test the update manually before pushing. There have been errors before
+# and because the service is proprietary and a paid account is necessary to do
+# anything with spotify automatic testing is not possible.
+
+# As an optional argument you can specify the snapcraft channel to update to.
+# Default is `stable` and only stable updates should be pushed to nixpkgs. For
+# testing you may specify `candidate` or `edge`.
+
+
+channel="${1:-stable}" # stable/candidate/edge
+nixpkgs="$(git rev-parse --show-toplevel)"
+spotify_nix="$nixpkgs/pkgs/applications/audio/spotify/linux.nix"
+
+
+#
+# find the newest stable spotify version avaiable on snapcraft
+#
+
+# create bash array from snap info
+snap_info=($(
+  curl -s -H 'X-Ubuntu-Series: 16' \
+    "https://api.snapcraft.io/api/v1/snaps/details/spotify?channel=$channel" \
+  | jq --raw-output \
+    '.revision,.download_sha512,.version,.last_updated'
+))
+
+# "revision" is the actual version identifier on snapcraft, the "version" is
+# just for human consumption. Revision is just an integer that gets increased
+# by one every (stable or unstable) release.
+revision="${snap_info[0]}"
+sha512="${snap_info[1]}"
+upstream_version="${snap_info[2]}"
+last_updated="${snap_info[3]}"
+
+echo "Latest $channel release is $upstream_version from $last_updated."
+
+#
+# read the current spotify version from the currently *committed* nix expression
+#
+
+current_nix_version=$(
+  grep 'version\s*=' "$spotify_nix" \
+  | sed -Ene 's/.*"(.*)".*/\1/p'
+)
+
+echo "Current nix version: $current_nix_version"
+
+#
+# update the nix expression if the versions differ
+#
+
+if [[ "$current_nix_version" = "$upstream_version" ]]; then
+  echo "Spotify is already up-to-date"
+  exit 0
+fi
+
+echo "Updating from ${current_nix_version} to ${upstream_version}, released on ${last_updated}"
+
+# search-and-replace revision, hash and version
+sed --regexp-extended \
+  -e 's/rev\s*=\s*"[0-9]+"\s*;/rev = "'"${revision}"'";/' \
+  -e 's/sha512\s*=\s*"[^"]*"\s*;/sha512 = "'"${sha512}"'";/' \
+  -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
+  -i "$spotify_nix"
+
+#
+# try to build the updated version
+#
+
+export NIXPKGS_ALLOW_UNFREE=1
+if ! nix-build -A spotify "$nixpkgs"; then
+  echo "The updated spotify failed to build."
+  exit 1
+fi
+
+# Commit changes
+git add "$spotify_nix"
+git commit -m "spotify: ${current_nix_version} -> ${upstream_version}"
diff --git a/pkgs/applications/audio/spotify/update.sh b/pkgs/applications/audio/spotify/update.sh
deleted file mode 100755
index 8c466e836cd2..000000000000
--- a/pkgs/applications/audio/spotify/update.sh
+++ /dev/null
@@ -1,89 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq git gnused gnugrep
-
-
-# executing this script without arguments will
-# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
-# - read the current spotify version from the current nix expression
-# - update the nix expression if the versions differ
-# - try to build the updated version, exit if that fails
-# - give instructions for upstreaming
-
-# Please test the update manually before pushing. There have been errors before
-# and because the service is proprietary and a paid account is necessary to do
-# anything with spotify automatic testing is not possible.
-
-# As an optional argument you can specify the snapcraft channel to update to.
-# Default is `stable` and only stable updates should be pushed to nixpkgs. For
-# testing you may specify `candidate` or `edge`.
-
-
-channel="${1:-stable}" # stable/candidate/edge
-nixpkgs="$(git rev-parse --show-toplevel)"
-spotify_nix="$nixpkgs/pkgs/applications/audio/spotify/linux.nix"
-
-
-#
-# find the newest stable spotify version avaiable on snapcraft
-#
-
-# create bash array from snap info
-snap_info=($(
-  curl -s -H 'X-Ubuntu-Series: 16' \
-    "https://api.snapcraft.io/api/v1/snaps/details/spotify?channel=$channel" \
-  | jq --raw-output \
-    '.revision,.download_sha512,.version,.last_updated'
-))
-
-# "revision" is the actual version identifier on snapcraft, the "version" is
-# just for human consumption. Revision is just an integer that gets increased
-# by one every (stable or unstable) release.
-revision="${snap_info[0]}"
-sha512="${snap_info[1]}"
-upstream_version="${snap_info[2]}"
-last_updated="${snap_info[3]}"
-
-echo "Latest $channel release is $upstream_version from $last_updated."
-
-#
-# read the current spotify version from the currently *committed* nix expression
-#
-
-current_nix_version=$(
-  grep 'version\s*=' "$spotify_nix" \
-  | sed -Ene 's/.*"(.*)".*/\1/p'
-)
-
-echo "Current nix version: $current_nix_version"
-
-#
-# update the nix expression if the versions differ
-#
-
-if [[ "$current_nix_version" = "$upstream_version" ]]; then
-  echo "Spotify is already up-to-date"
-  exit 0
-fi
-
-echo "Updating from ${current_nix_version} to ${upstream_version}, released on ${last_updated}"
-
-# search-and-replace revision, hash and version
-sed --regexp-extended \
-  -e 's/rev\s*=\s*"[0-9]+"\s*;/rev = "'"${revision}"'";/' \
-  -e 's/sha512\s*=\s*"[^"]*"\s*;/sha512 = "'"${sha512}"'";/' \
-  -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
-  -i "$spotify_nix"
-
-#
-# try to build the updated version
-#
-
-export NIXPKGS_ALLOW_UNFREE=1
-if ! nix-build -A spotify "$nixpkgs"; then
-  echo "The updated spotify failed to build."
-  exit 1
-fi
-
-# Commit changes
-git add "$spotify_nix"
-git commit -m "spotify: ${current_nix_version} -> ${upstream_version}"
