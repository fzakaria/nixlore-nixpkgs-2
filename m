From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fix shellcheck issues
Date: Mon, 08 Jun 2020 12:06:42 +0000
Message-ID: <89799.patch.a4c9a4bd2b1f@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/a4c9a4bd2b1f017ff4a407aeab6d893831b452fe
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/update-mods.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/factorio/update-mods.sh b/pkgs/games/factorio/update-mods.sh
index 044792dbe117..aa025aa267e0 100755
--- a/pkgs/games/factorio/update-mods.sh
+++ b/pkgs/games/factorio/update-mods.sh
@@ -2,15 +2,15 @@
 #! nix-shell -i bash -p jq nix coreutils curl
 set -eu -o pipefail
 
+# Lint: shellcheck -s bash update-mods.sh
+
 # TODO:
 # - Filter for stable and experimental mods by factorio_version (in info_json) in releases.
 
-base_url="https://mods.factorio.com/"
-
 echo "Updating mods."
 
-cat mods.json | jq -r '.[].name' | sort -u | while read name; do
-    mod_json="$(curl -s https://mods.factorio.com/api/mods/${name}/full)"
+jq -r '.[].name' < mods.json | sort -u | while read -r name; do
+    mod_json="$(curl -s https://mods.factorio.com/api/mods/"${name}"/full)"
     version="$(jq -r '.releases[] | .version' <<< "$mod_json" | sort -V | tail -n1)"
     echo "$name $version" 1>&2
 
