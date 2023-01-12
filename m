From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] flutter.mkFlutterApp: fix nondeterminism in deps fetching
Date: Thu, 12 Jan 2023 01:43:24 +0000
Message-ID: <210287.patch.103dbfece097@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287/commits/103dbfece097f044545dbfeef8468b4e411cd01d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 2f126ac10e91..57327b103b95 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -114,6 +114,18 @@ let
         make_deterministic_repo "$(dirname "$repoGit")"
       done
 
+      if [ -d "$RES/.pub-cache/git/cache" ]; then
+        find "$RES/.pub-cache/git/cache" -mindepth 1 -maxdepth 1 -type d | while read -r repoGit; do
+          (
+            cd "$repoGit"
+            git config pack.threads 1
+            git repack -A -d -f
+            rm -f config
+            git gc --prune=all --keep-largest-pack
+          )
+        done
+      fi
+
       # dart _fetchedAt, etc
       DART_DATE=$(date --date="@$SOURCE_DATE_EPOCH" -In | sed "s|,|.|g" | sed "s|+.*||g")
       find "$RES/.pub-cache" -iname "*.json" -exec sed -r 's|.*_fetchedAt.*|    "_fetchedAt": "'"$DART_DATE"'",|g' -i {} +
