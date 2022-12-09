From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] clash-geoip: remove old update script
Date: Fri, 09 Dec 2022 10:19:23 +0000
Message-ID: <205275.patch.c8c93b4d6206@nixpkgs.nixlore.dev>
In-Reply-To: <205275@nixpkgs.nixlore.dev>
References: <205275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205275/commits/c8c93b4d62064668f05291f129d8f09e020d578a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/clash-geoip/update.sh | 6 ------
 1 file changed, 6 deletions(-)
 delete mode 100755 pkgs/data/misc/clash-geoip/update.sh

diff --git a/pkgs/data/misc/clash-geoip/update.sh b/pkgs/data/misc/clash-geoip/update.sh
deleted file mode 100755
index f4d5edcd5ca8..000000000000
--- a/pkgs/data/misc/clash-geoip/update.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p common-updater-scripts curl jq
-set -euo pipefail
-
-RELEASE=$(curl "https://api.github.com/repos/Dreamacro/maxmind-geoip/releases/latest")
-update-source-version clash-geoip "$(echo $RELEASE | jq -r .tag_name)"
