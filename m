From: "Nick Gerace" <nickagerace@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reindeer: ensure date is based on universal time
Date: Wed, 31 May 2023 17:56:07 +0000
Message-ID: <235241.patch.538af4f9e3d1@nixpkgs.nixlore.dev>
In-Reply-To: <235241@nixpkgs.nixlore.dev>
References: <235241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235241/commits/538af4f9e3d1df4df697d4a9a697c5405426e83f
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nick Gerace <nickagerace@gmail.com>
---
 pkgs/development/tools/reindeer/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/reindeer/update.sh b/pkgs/development/tools/reindeer/update.sh
index 8047fb2bbdc0..2a34ede61518 100755
--- a/pkgs/development/tools/reindeer/update.sh
+++ b/pkgs/development/tools/reindeer/update.sh
@@ -2,7 +2,7 @@
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq nix-prefetch common-updater-scripts mktemp nix coreutils
 
 # First, check that we only update once per day since the version tag is dependent on the date.
-NEW_VERSION="unstable-$(date +%F)"
+NEW_VERSION="unstable-$(date -u +%F)"
 CURRENT_VERSION=$(nix-instantiate --eval -E "with import ./. {}; reindeer.version" | tr -d '"')
 if [[ "$NEW_VERSION" == "$CURRENT_VERSION" ]]; then
     echo "skipping reindeer update within same day (version: \"$CURRENT_VERSION\")"
