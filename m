From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/jellyfin: Add dataDir and cacheDir to module
Date: Sun, 27 Mar 2022 23:47:14 +0000
Message-ID: <166014.patch.4d817bb5e230@nixpkgs.nixlore.dev>
In-Reply-To: <166014@nixpkgs.nixlore.dev>
References: <166014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166014/commits/4d817bb5e23011b824a89b75e423f46b852b7bb3
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyfin.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 04cf82f8a46b..6246f61d4cd0 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -31,6 +31,18 @@ in
         description = "Group under which jellyfin runs.";
       };
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/jellyfin";
+        description = "This is the directory that will hold all Jellyfin data, and is also used as a default base directory.";
+      };
+      
+      cacheDir = mkOption {
+        type = types.str;
+        default = "/var/cache/jellyfin";
+        description = "This is the directory containing the server cache.";
+      };
+      
       openFirewall = mkOption {
         type = types.bool;
         default = false;
@@ -52,9 +64,9 @@ in
       serviceConfig = rec {
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = "jellyfin";
-        CacheDirectory = "jellyfin";
-        ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
+        StateDirectory = cfg.dataDir;
+        CacheDirectory = cfg.cacheDir;
+        ExecStart = "${cfg.package}/bin/jellyfin --datadir '${StateDirectory}' --cachedir '${CacheDirectory}'";
         Restart = "on-failure";
 
         # Security options:
