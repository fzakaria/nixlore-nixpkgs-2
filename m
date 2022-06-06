From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ArchiSteamFarm: fix tmp filling up
Date: Mon, 06 Jun 2022 00:16:12 +0000
Message-ID: <176487.patch.70a7d055f5c3@nixpkgs.nixlore.dev>
In-Reply-To: <176487@nixpkgs.nixlore.dev>
References: <176487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176487/commits/70a7d055f5c3e9bc5569e70fffb48a2d78d0a55d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/updater.sh | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
index 9baedde025da..4ff04432040b 100755
--- a/pkgs/applications/misc/ArchiSteamFarm/updater.sh
+++ b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
@@ -25,6 +25,11 @@ fi
 store_src="$(nix-build -A ArchiSteamFarm.src --no-out-link)"
 platforms="$(nix-instantiate --strict --eval --json -A ArchiSteamFarm.meta.platforms | jq -r .[])"
 src="$(mktemp -d /tmp/ArchiSteamFarm-src.XXX)"
+
+trap '
+  rm -r "$src"
+' EXIT
+
 cp -rT "$store_src" "$src"
 chmod -R +w "$src"
 
@@ -44,9 +49,5 @@ for i in $platforms; do
   || echo "Did you set up binformat for $i?";
 done;
 
-trap '
-  popd
-  rm -r "$src"
-' EXIT
 cd "$asf_path"
 ./web-ui/update.sh
