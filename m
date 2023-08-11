From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] change update.sh
Date: Fri, 11 Aug 2023 13:35:47 +0000
Message-ID: <248533.patch.0a5f1e32811d@nixpkgs.nixlore.dev>
In-Reply-To: <248533@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533/commits/0a5f1e32811daff26dc1c41116f42e8cc3c0a9cd
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/deck/update.sh | 48 +++++++++++++++------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/deck/update.sh b/pkgs/applications/networking/deck/update.sh
index e3b4c9c5ffd3..2d1eca84ece8 100755
--- a/pkgs/applications/networking/deck/update.sh
+++ b/pkgs/applications/networking/deck/update.sh
@@ -1,20 +1,42 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl coreutils jq common-updater-scripts
+#!nix-shell -i bash -p curl gnugrep gnused jq
 
-set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
+set -x -eu -o pipefail
 
-DECK_LATEST_VERSION=$(curl -s "https://api.github.com/repos/kong/deck/releases?per_page=1" | jq -r '.[0].name')
-CURRENT_VERSION=v$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)
+NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
+DECK_PATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
 
-if [[ "$DECK_LATEST_VERSION" == "$CURRENT_VERSION" ]]; then
-  echo "Already up to date!"
-  exit 0
-fi
+OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; deck.version or (builtins.parseDrvName deck.name).version" | tr -d '"')"
+LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/kong/deck/releases/latest | jq -r '.tag_name')
+LATEST_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
+
+if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
+    SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/kong/deck/archive/refs/tags/${LATEST_TAG}.tar.gz)
+    NEW_HASH=$(curl -s https://api.github.com/repos/kong/deck/tags | jq -rc ".[] | select(.name==\"$LATEST_TAG\")|.commit.sha" | head -c 7 -)
+
+    setKV () {
+        sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "${DECK_PATH}/default.nix"
+    }
 
-CURRENT_HASH=$(sed -nE 's/\s*short_hash = "(.*)".*/\1/p' ./default.nix)
-NEW_HASH=$(curl -s https://api.github.com/repos/kong/deck/tags | jq -rc '.[] | select(.name=="$DECK_LATEST_VERSION")|.commit.sha' | head -c 7 -)
 
-sed -i "s|$CURRENT_HASH|$NEW_HASH|" "./default.nix"
+    setKV version ${LATEST_VERSION}
+    setKV sha256 "${SHA256}"
+    setKV short_hash "${NEW_HASH}"
+    sed -i 's/vendorHash/vendorSha256/g' "${DECK_PATH}/default.nix"
+    setKV vendorSha256 "0000000000000000000000000000000000000000000000000000" # The same as lib.fakeSha256
 
-update-source-version deck "${DECK_LATEST_VERSION//v/}"
+    set +e
+    VENDOR_SHA256=$(nix-build --no-out-link -A deck $NIXPKGS_PATH 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')
+    set -e
+
+    if [ -n "${VENDOR_SHA256:-}" ]; then
+        sed -i 's/vendorSha256/vendorHash/g' "${DECK_PATH}/default.nix"
+        setKV vendorHash ${VENDOR_SHA256}
+    else
+        echo "Update failed. VENDOR_SHA256 is empty."
+        exit 1
+    fi
+
+else
+    echo "deck is already up-to-date at $OLD_VERSION"
+fi
