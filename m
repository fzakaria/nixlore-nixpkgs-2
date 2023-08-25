From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/locate: ensure first run and clean up
Date: Fri, 25 Aug 2023 12:18:53 +0000
Message-ID: <251356.patch.ffee2aacef7e@nixpkgs.nixlore.dev>
In-Reply-To: <251356@nixpkgs.nixlore.dev>
References: <251356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251356/commits/ffee2aacef7e319764a1c7dc521a9d1962816212
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the systemd service that updates the database will only run
at night, so after enabling `services.locate`, it is impossible to use
`locate` without manually running the indexer once. This PR triggers the
indexer on activation if the index doesn't exist.

Additionally, a few other changes:

1. get rid of a configurable database path since `/var/cache` is the
   right place for this anyway
2. create a dedicated directory for the database so the updater has a
   place in which it can do whatever it wants without having to manually
   whitelist paths or grant full RW access to `/var/cache`
3. use the systemd built-ins for limiting RW instead of manually black-
   and whitelisting paths
4. ensure that the updater runs even if the machine was off at the
   scheduled time
5. only run the indexer when on AC power to avoid eating battery
---
 nixos/modules/misc/locate.nix | 112 ++++++++++++++++++----------------
 1 file changed, 60 insertions(+), 52 deletions(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index acf441cda6288..daf06de59ccb8 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -6,13 +6,20 @@ let
   cfg = config.services.locate;
   isMLocate = hasPrefix "mlocate" cfg.locate.name;
   isPLocate = hasPrefix "plocate" cfg.locate.name;
-  isMorPLocate = (isMLocate || isPLocate);
+  isMorPLocate = isMLocate || isPLocate;
   isFindutils = hasPrefix "findutils" cfg.locate.name;
+  boolToStr = bool:
+    if bool then "yes" else "no";
+  autoRun = cfg.interval != "never";
+  dir = "/var/cache/locate"; # it gets its own directory in which it can do whatever it wants
+  db = "${dir}/locatedb";
+
 in
 {
   imports = [
     (mkRenamedOptionModule [ "services" "locate" "period" ] [ "services" "locate" "interval" ])
     (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths")
+    (mkRemovedOptionModule [ "services" "locate" "output" ] "Systemd manages the path now")
   ];
 
   options.services.locate = with types; {
@@ -59,14 +66,6 @@ in
       '';
     };
 
-    output = mkOption {
-      type = path;
-      default = "/var/cache/locatedb";
-      description = lib.mdDoc ''
-        The database file to build.
-      '';
-    };
-
     localuser = mkOption {
       type = nullOr str;
       default = "nobody";
@@ -210,42 +209,39 @@ in
 
     security.wrappers =
       let
-        common = {
+        common = attrs: {
+          source = lib.getExe cfg.locate;
           owner = "root";
           permissions = "u+rx,g+x,o+x";
           setgid = true;
           setuid = false;
-        };
-        mlocate = (mkIf isMLocate {
+        } // attrs;
+        mlocate = common {
           group = "mlocate";
-          source = "${cfg.locate}/bin/locate";
-        });
-        plocate = (mkIf isPLocate {
+        };
+        plocate = common {
           group = "plocate";
-          source = "${cfg.locate}/bin/plocate";
-        });
+        };
       in
       mkIf isMorPLocate {
-        locate = mkMerge [ common mlocate plocate ];
-        plocate = (mkIf isPLocate (mkMerge [ common plocate ]));
+        locate = if isMLocate then mlocate else plocate;
+        plocate = mkIf isPLocate plocate;
       };
 
-    nixpkgs.config = { locate.dbfile = cfg.output; };
+    nixpkgs.config = { locate.dbfile = db; };
 
-    environment.systemPackages = [ cfg.locate ];
+    environment = {
+      # write /etc/updatedb.conf for manual calls to `updatedb`
+      etc."updatedb.conf".text = ''
+        PRUNEFS="${lib.concatStringsSep " " cfg.pruneFS}"
+        PRUNENAMES="${lib.concatStringsSep " " cfg.pruneNames}"
+        PRUNEPATHS="${lib.concatStringsSep " " cfg.prunePaths}"
+        PRUNE_BIND_MOUNTS="${boolToStr cfg.pruneBindMounts}"
+      '';
 
-    environment.variables = mkIf (!isMorPLocate) { LOCATE_PATH = cfg.output; };
+      systemPackages = [ cfg.locate ];
 
-    environment.etc = {
-      # write /etc/updatedb.conf for manual calls to `updatedb`
-      "updatedb.conf" = {
-        text = ''
-          PRUNEFS="${lib.concatStringsSep " " cfg.pruneFS}"
-          PRUNENAMES="${lib.concatStringsSep " " cfg.pruneNames}"
-          PRUNEPATHS="${lib.concatStringsSep " " cfg.prunePaths}"
-          PRUNE_BIND_MOUNTS="${if cfg.pruneBindMounts then "yes" else "no"}"
-        '';
-      };
+      variables = mkIf (!isMorPLocate) { LOCATE_PATH = db; };
     };
 
     warnings = optional (isMorPLocate && cfg.localuser != null)
@@ -271,41 +267,53 @@ in
           in
           ''
             exec ${cfg.locate}/bin/updatedb \
-              --output ${toString cfg.output} ${concatStringsSep " " args} \
-              --prune-bind-mounts ${if cfg.pruneBindMounts then "yes" else "no"} \
+              --output ${db} ${concatStringsSep " " args} \
+              --prune-bind-mounts ${boolToStr cfg.pruneBindMounts} \
               ${concatStringsSep " " cfg.extraFlags}
           ''
         else ''
           exec ${cfg.locate}/bin/updatedb \
-            ${optionalString (cfg.localuser != null && !isMorPLocate) "--localuser=${cfg.localuser}"} \
-            --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
+            ${optionalString (cfg.localuser != null) "--localuser=${cfg.localuser}"} \
+            --output=${db} ${concatStringsSep " " cfg.extraFlags}
         '';
       environment = optionalAttrs (!isMorPLocate) {
         PRUNEFS = concatStringsSep " " cfg.pruneFS;
         PRUNEPATHS = concatStringsSep " " cfg.prunePaths;
         PRUNENAMES = concatStringsSep " " cfg.pruneNames;
-        PRUNE_BIND_MOUNTS = if cfg.pruneBindMounts then "yes" else "no";
+        PRUNE_BIND_MOUNTS = boolToStr cfg.pruneBindMounts;
+      };
+
+      unitConfig.ConditionACPower = true;
+
+      serviceConfig = {
+        Nice = 19;
+        CPUSchedulingPolicy = "idle";
+        IOSchedulingClass = "idle";
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateNetwork = true;
+        NoNewPrivileges = true;
+        ProtectHome = "read-only";
+        ProtectSystem = "strict";
+        CacheDirectory = baseNameOf dir;
       };
-      serviceConfig.Nice = 19;
-      serviceConfig.IOSchedulingClass = "idle";
-      serviceConfig.PrivateTmp = "yes";
-      serviceConfig.PrivateNetwork = "yes";
-      serviceConfig.NoNewPrivileges = "yes";
-      serviceConfig.ReadOnlyPaths = "/";
-      # Use dirOf cfg.output because mlocate creates temporary files next to
-      # the actual database. We could specify and create them as well,
-      # but that would make this quite brittle when they change something.
-      # NOTE: If /var/cache does not exist, this leads to the misleading error message:
-      # update-locatedb.service: Failed at step NAMESPACE spawning …/update-locatedb-start: No such file or directory
-      serviceConfig.ReadWritePaths = dirOf cfg.output;
     };
 
-    systemd.timers.update-locatedb = mkIf (cfg.interval != "never") {
-      description = "Update timer for locate database";
+    systemd.timers.update-locatedb = mkIf autoRun {
+      inherit (config.systemd.services.update-locatedb) description;
       partOf = [ "update-locatedb.service" ];
       wantedBy = [ "timers.target" ];
-      timerConfig.OnCalendar = cfg.interval;
+      timerConfig = {
+        OnCalendar = cfg.interval;
+        Persistent = true;
+      };
     };
+
+    system.activationScripts.locate.text = mkIf autoRun ''
+      if [ ! -f ${db} ]; then
+        ${lib.getBin pkgs.systemd}/bin/systemctl start update-locatedb.service --no-block
+      fi
+    '';
   };
 
   meta.maintainers = with lib.maintainers; [ SuperSandro2000 ];
