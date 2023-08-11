From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] deck: add updateScript
Date: Fri, 11 Aug 2023 13:35:43 +0000
Message-ID: <248533.patch.6a0840f8574b@nixpkgs.nixlore.dev>
In-Reply-To: <248533@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533/commits/6a0840f8574b8bab4809fd4bd4fa48054bbe57ff
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add update.sh to passthru.updateScript for updating short_hash automatically
---
 pkgs/applications/networking/deck/default.nix |  2 ++
 pkgs/applications/networking/deck/update.sh   | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100755 pkgs/applications/networking/deck/update.sh

diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
index ba5204b66139..8ed668820113 100644
--- a/pkgs/applications/networking/deck/default.nix
+++ b/pkgs/applications/networking/deck/default.nix
@@ -23,6 +23,8 @@ in buildGoModule rec {
 
   vendorHash = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
 
+  passthru.updateScript = ./update.sh;
+
   postInstall = ''
     installShellCompletion --cmd deck \
       --bash <($out/bin/deck completion bash) \
diff --git a/pkgs/applications/networking/deck/update.sh b/pkgs/applications/networking/deck/update.sh
new file mode 100755
index 000000000000..e3b4c9c5ffd3
--- /dev/null
+++ b/pkgs/applications/networking/deck/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl coreutils jq common-updater-scripts
+
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+DECK_LATEST_VERSION=$(curl -s "https://api.github.com/repos/kong/deck/releases?per_page=1" | jq -r '.[0].name')
+CURRENT_VERSION=v$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)
+
+if [[ "$DECK_LATEST_VERSION" == "$CURRENT_VERSION" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+CURRENT_HASH=$(sed -nE 's/\s*short_hash = "(.*)".*/\1/p' ./default.nix)
+NEW_HASH=$(curl -s https://api.github.com/repos/kong/deck/tags | jq -rc '.[] | select(.name=="$DECK_LATEST_VERSION")|.commit.sha' | head -c 7 -)
+
+sed -i "s|$CURRENT_HASH|$NEW_HASH|" "./default.nix"
+
+update-source-version deck "${DECK_LATEST_VERSION//v/}"
