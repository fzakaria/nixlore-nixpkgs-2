From: "Giulio De Pasquale" <giulio@depasquale.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Drop StateDirectory and CacheDirectory in favor of cfg.cacheDir and cfg.dataDir
Date: Sun, 27 Mar 2022 23:47:15 +0000
Message-ID: <166014.patch.7b81260f2074@nixpkgs.nixlore.dev>
In-Reply-To: <166014@nixpkgs.nixlore.dev>
References: <166014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166014/commits/7b81260f207443b7160743ed0290ff252f15c3b7
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyfin.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 6246f61d4cd0..c37be16c9b86 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -64,9 +64,7 @@ in
       serviceConfig = rec {
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = cfg.dataDir;
-        CacheDirectory = cfg.cacheDir;
-        ExecStart = "${cfg.package}/bin/jellyfin --datadir '${StateDirectory}' --cachedir '${CacheDirectory}'";
+        ExecStart = "${cfg.package}/bin/jellyfin --datadir '${cfg.dataDir}' --cachedir '${cfg.cacheDir}'";
         Restart = "on-failure";
 
         # Security options:
