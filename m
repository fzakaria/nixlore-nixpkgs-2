From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] losslesscut: update.sh: use UPDATE_NIX_ATTR_PATH
Date: Sun, 13 Dec 2026 23:28:47 +0000
Message-ID: <602117.patch.43b4b4ff0878@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117/commits/43b4b4ff0878872b65d2700a92247fd92dec9fb4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index be215b6fb853..e942e17aff15 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -13,11 +13,11 @@ if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
 fi
 
 # Update version and src.hash
-nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion" --src-only
+nix-update "$UPDATE_NIX_ATTR_PATH" --version "$latestVersion" --src-only
 
 # Update missing-hashes.json
-src=$(nix-build --no-link "$PWD" -A "$UPDATE_NIX_PNAME.src")
+src=$(nix-build --no-link "$PWD" -A "$UPDATE_NIX_ATTR_PATH.src")
 yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$ROOT/missing-hashes.json"
 
 # Update offlineCache
-nix-update "$UPDATE_NIX_PNAME" --version skip
+nix-update "$UPDATE_NIX_ATTR_PATH" --version skip
