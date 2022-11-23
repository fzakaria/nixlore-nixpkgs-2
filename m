From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] nixos/sourcehut: fix hg service
Date: Wed, 23 Nov 2022 23:02:17 +0000
Message-ID: <202608.patch.d9de110079a5@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/d9de110079a5a3ecefaa7969f1d688f30cf89425
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/sourcehut: fix hg username

the hg service uses the dispatcher of the git service. Since the
username displayed on the webpage is determined by the settings of the
dispatcher, it needs access to the relevant config section.
---
 .../services/misc/sourcehut/default.nix       | 43 +++++++++++++------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 4ec3b0052771..c0d5aa09a71b 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -21,6 +21,11 @@ let
     (filterAttrs (k: v: v != null)
     (mapAttrs (section: v:
       let srvMatch = builtins.match "^([a-z]*)\\.sr\\.ht(::.*)?$" section; in
+      # the hg service uses the dispatcher of the git services,
+      # so it needs access to the corresponding config section
+      if srvMatch == [ "git" "::dispatch" ] && srv == "hg"
+      then v
+      else
       if srvMatch == null # Include sections shared by all services
       || head srvMatch == srv # Include sections for the service being configured
       then v
@@ -889,7 +894,7 @@ in
               ''}:/usr/bin/hgsrht-keys"
               "${pkgs.writeShellScript "hgsrht-shell-wrapper" ''
                 set -e
-                cd /run/sourcehut/hgsrht/subdir
+                cd /run/sourcehut/hgsrht
                 set -x
                 exec -a "$0" ${pkgs.sourcehut.hgsrht}/bin/hgsrht-shell "$@"
               ''}:/usr/bin/hgsrht-shell"
@@ -898,7 +903,7 @@ in
               "${pkgs.writeShellScript "hgsrht-hook-changegroup" ''
                 set -e
                 test -e "''$PWD"/config.ini ||
-                ln -s /run/sourcehut/hgsrht/config.ini "''$PWD"/config.ini
+                ${pkgs.coreutils}/bin/ln -s /run/sourcehut/hgsrht/config.ini "''$PWD"/config.ini
                 set -x
                 exec -a "$0" ${cfg.python}/bin/hgsrht-hook-changegroup "$@"
               ''}:/usr/bin/hgsrht-hook-changegroup"
@@ -1119,7 +1124,14 @@ in
     (import ./service.nix "hg" (let
       baseService = {
         path = [ cfg.hg.package ];
-        serviceConfig.BindPaths = [ "${cfg.settings."hg.sr.ht".repos}:/var/lib/sourcehut/hgsrht/repos" ];
+        serviceConfig.BindPaths = [
+          "${cfg.settings."hg.sr.ht".repos}:/var/lib/sourcehut/hgsrht/repos"
+          "${pkgs.writeText "hgsrht-hgrc"
+            ''
+            [extensions]
+            hgext = ${pkgs.sourcehut.hgsrht}/lib/python3.10/site-packages/hgsrht/hgext
+            ''}:/etc/mercurial/hgrc"
+          ];
       };
       in {
       inherit configIniOfService;
@@ -1131,15 +1143,18 @@ in
       apiConfig = {
         path = [ cfg.hg.package ];
       };
-      extraTimers.hgsrht-periodic = {
-        service = baseService;
-        timerConfig.OnCalendar = ["*:0/20"];
-      };
-      extraTimers.hgsrht-clonebundles = mkIf cfg.hg.cloneBundles {
-        service = baseService;
-        timerConfig.OnCalendar = ["daily"];
-        timerConfig.AccuracySec = "1h";
-      };
+      extraTimers = {
+        hgsrht-periodic = {
+          service = baseService;
+          timerConfig.OnCalendar = ["*:0/20"];
+        };
+      } // (if cfg.hg.cloneBundles then {
+          hgsrht-clonebundles = {
+            service = baseService;
+            timerConfig.OnCalendar = ["daily"];
+            timerConfig.AccuracySec = "1h";
+          };
+        } else {});
       extraConfig = mkMerge [
         {
           users.users.${cfg.hg.user}.shell = pkgs.bash;
@@ -1150,6 +1165,10 @@ in
               mkDefault "${cfg.hg.user}:${cfg.hg.group}";
           };
           systemd.services.sshd = baseService;
+          systemd.tmpfiles.rules =
+            [ "D ${cfg.settings."hg.sr.ht".repos} 700 ${cfg.hg.user} ${cfg.hg.group} - - "
+              "L+ /var/log/hgsrht-shell - - - - /dev/null"
+            ];
         }
         (mkIf cfg.nginx.enable {
           # Allow nginx access to repositories
