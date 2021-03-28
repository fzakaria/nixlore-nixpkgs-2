From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radarr: change sed separator in update script
Date: Sun, 28 Mar 2021 11:50:44 +0000
Message-ID: <117877.patch.72850d84f874@nixpkgs.nixlore.dev>
In-Reply-To: <117877@nixpkgs.nixlore.dev>
References: <117877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117877/commits/72850d84f874968f543614dd23d2b8c11a0d457b
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/radarr/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/radarr/update.sh b/pkgs/servers/radarr/update.sh
index ad5364ec7218..240689eb4537 100755
--- a/pkgs/servers/radarr/update.sh
+++ b/pkgs/servers/radarr/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl nix-prefetch jq
+#!nix-shell -i bash -p curl gnused nix-prefetch jq
 
 set -e
 
@@ -17,7 +17,7 @@ updateHash()
     hash=$(nix-prefetch-url --type sha256 $url)
     sriHash="$(nix to-sri --type sha256 $hash)"
 
-    sed -i "s/$hashKey = \"[a-zA-Z0-9\/+-=]*\";/$hashKey = \"$sriHash\";/g" "$dirname/default.nix"
+    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
 }
 
 updateVersion()
