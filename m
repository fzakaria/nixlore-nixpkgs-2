From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: simplify update script
Date: Thu, 28 Sep 2023 18:40:58 +0000
Message-ID: <257881.patch.a985e3c9ff3b@nixpkgs.nixlore.dev>
In-Reply-To: <257881@nixpkgs.nixlore.dev>
References: <257881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257881/commits/a985e3c9ff3b5271b50fb4c397f386b0574db272
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
index 7f3fb522c163..78a67e95cad9 100755
--- a/pkgs/servers/mastodon/update.sh
+++ b/pkgs/servers/mastodon/update.sh
@@ -78,7 +78,6 @@ trap cleanup EXIT
 echo "Fetching source code $REVISION"
 JSON=$(nix-prefetch-github "$OWNER" "$REPO" --rev "$REVISION" 2> $WORK_DIR/nix-prefetch-git.out)
 HASH="$(echo "$JSON" | jq -r .hash)"
-HASH="$(nix hash to-sri --type sha256 "$HASH")"
 
 echo "Creating version.nix"
 echo "\"$VERSION\"" | sed 's/^"v/"/' > version.nix
