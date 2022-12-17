From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: add options datadir, cachedir, logdir
Date: Sat, 17 Dec 2022 22:06:00 +0000
Message-ID: <206621.patch.bde745485041@nixpkgs.nixlore.dev>
In-Reply-To: <206621@nixpkgs.nixlore.dev>
References: <206621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206621/commits/bde7454850413f51560ef6eddf1960c03410f1d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some systemd options that break UNIX semantics or are
otherwise useless.
---
 nixos/modules/services/misc/jellyfin.nix | 39 +++++++++++++++++++-----
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index f49657a07533..0363d5b701b0 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -40,10 +40,35 @@ in
           only be used if they are unchanged.
         '';
       };
+
+      datadir = mkOption {
+        type = types.str;
+        default = "/var/lib/jellyfin";
+        description = "Path to use for the data folder (database files, etc.).";
+      };
+
+      cachedir = mkOption {
+        type = types.str;
+        default = "/var/cache/jellyfin";
+        description = "Path to use for caching.";
+      };
+
+      logdir = mkOption {
+        type = types.str;
+        default = "/var/log/jellyfin";
+        description = "Path to use for writing log files.";
+      };
     };
   };
 
   config = mkIf cfg.enable {
+    systemd.tmpfiles.rules =
+      map (dir: "d ${dir} 0770 ${cfg.user} ${cfg.group} -") [
+        cfg.datadir
+        cfg.cachedir
+        cfg.logdir
+      ];
+
     systemd.services.jellyfin = {
       description = "Jellyfin Media Server";
       after = [ "network.target" ];
@@ -55,13 +80,11 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = "jellyfin";
-        StateDirectoryMode = "0700";
-        CacheDirectory = "jellyfin";
-        CacheDirectoryMode = "0700";
-        UMask = "0077";
-        WorkingDirectory = "/var/lib/jellyfin";
-        ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
+        StateDirectory = cfg.datadir;
+        CacheDirectory = cfg.cachedir;
+        LogsDirectory = cfg.logdir;
+        WorkingDirectory = cfg.datadir;
+        ExecStart = "${cfg.package}/bin/jellyfin --datadir '${cfg.datadir}' --cachedir '${cfg.cachedir}' --logdir '${cfg.logdir}'";
         Restart = "on-failure";
         TimeoutSec = 15;
         SuccessExitStatus = ["0" "143"];
@@ -83,7 +106,6 @@ in
         PrivateTmp = !config.boot.isContainer;
         # needed for hardware accelaration
         PrivateDevices = false;
-        PrivateUsers = true;
         RemoveIPC = true;
 
         SystemCallFilter = [
@@ -111,6 +133,7 @@ in
       jellyfin = {
         group = cfg.group;
         isSystemUser = true;
+        home = cfg.datadir;
       };
     };
 
