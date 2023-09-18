From: "Jan Votava" <votava@deployment.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: fix update script files output path
Date: Mon, 18 Sep 2023 10:22:33 +0000
Message-ID: <255855.patch.e528d652de7d@nixpkgs.nixlore.dev>
In-Reply-To: <255855@nixpkgs.nixlore.dev>
References: <255855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255855/commits/e528d652de7d56225da3492a6ae9c7d5d86009c4
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/timoni/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
index 4e997beeece5..fb1426fbc821 100755
--- a/pkgs/applications/networking/cluster/timoni/update.sh
+++ b/pkgs/applications/networking/cluster/timoni/update.sh
@@ -40,6 +40,6 @@ cat <<EOF
     "attrPath": "$ATTR",
     "oldVersion": "$PREV_VERSION",
     "newVersion": "$NEXT_VERSION",
-    "files": ["$PWD/default.nix.nix"]
+    "files": ["$NIXPKGS_ROOT/pkgs/applications/networking/cluster/timoni/default.nix"]
 }]
 EOF
