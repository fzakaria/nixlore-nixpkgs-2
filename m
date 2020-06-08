From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] factorio-mods: handle incompatible mods
Date: Mon, 08 Jun 2020 12:06:38 +0000
Message-ID: <89799.patch.9cf810382b41@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/9cf810382b413056fd33e1bf29f7f2242d8031bb
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/update-mods.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/factorio/update-mods.sh b/pkgs/games/factorio/update-mods.sh
index 4c0bfdf86ee5..88e099861893 100755
--- a/pkgs/games/factorio/update-mods.sh
+++ b/pkgs/games/factorio/update-mods.sh
@@ -18,7 +18,7 @@ cat mods.json | jq -r '.[].name' | sort | while read name; do
     sha1="$(nix-hash --to-base32 --type sha1 "$(jq -r '.sha1' <<< "$release_json")")"
 
     dependencies="$(jq '.info_json' <<< "$release_json")"
-    deps="$(jq '.dependencies | map(split(" ")[0] | select(. != "base" and . != "?" and . != "(?)"))' <<< "$dependencies")"
+    deps="$(jq '.dependencies | map(split(" ")[0] | select(. != "base" and (.|startswith("?")|not) and (.|startswith("(?)")|not) and (.|startswith("!")|not)))' <<< "$dependencies")"
     optionalDeps="$(jq '.dependencies | map(select(.|startswith("? ")) | split(" ")[1])' <<< "$dependencies")"
 
     jq "{
