From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] nixos/sourcehut: refactor common api services
Date: Wed, 23 Nov 2022 23:02:13 +0000
Message-ID: <202608.patch.740e782c3d29@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/740e782c3d29d126b47fa87e7ab77d7c5c594065
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/sourcehut/default.nix       | 33 +++----------------
 .../services/misc/sourcehut/service.nix       | 24 ++++++++++++++
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index a79149c8f58a..5d2ec4892073 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -917,11 +917,6 @@ in
       inherit configIniOfService;
       srvsrht = "buildsrht";
       port = 5002;
-      extraServices.buildsrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
-        serviceConfig.ExecStart = "${pkgs.sourcehut.buildsrht}/bin/buildsrht-api -b ${cfg.listenAddress}:${toString (cfg.builds.port + 100)}";
-      };
       # TODO: a celery worker on the master and worker are apparently needed
       extraServices.buildsrht-worker = let
         qemuPackage = pkgs.qemu_kvm;
@@ -1098,11 +1093,6 @@ in
           };
         })
       ];
-      extraServices.gitsrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
-        serviceConfig.ExecStart = "${pkgs.sourcehut.gitsrht}/bin/gitsrht-api -b ${cfg.listenAddress}:${toString (cfg.git.port + 100)}";
-      };
       extraServices.gitsrht-fcgiwrap = mkIf cfg.nginx.enable {
         serviceConfig = {
           # Socket is passed by gitsrht-fcgiwrap.socket
@@ -1137,6 +1127,9 @@ in
       } ];
       port = 5010;
       webhooks = true;
+      apiConfig = {
+        path = [ cfg.hg.package ];
+      };
       extraTimers.hgsrht-periodic = {
         service = baseService;
         timerConfig.OnCalendar = ["*:0/20"];
@@ -1146,11 +1139,6 @@ in
         timerConfig.OnCalendar = ["daily"];
         timerConfig.AccuracySec = "1h";
       };
-      extraServices.hgsrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
-        serviceConfig.ExecStart = "${pkgs.sourcehut.hgsrht}/bin/hgsrht-api -b ${cfg.listenAddress}:${toString (cfg.hg.port + 100)}";
-      };
       extraConfig = mkMerge [
         {
           users.users.${cfg.hg.user}.shell = pkgs.bash;
@@ -1211,11 +1199,6 @@ in
       inherit configIniOfService;
       port = 5006;
       webhooks = true;
-      extraServices.listssrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
-        serviceConfig.ExecStart = "${pkgs.sourcehut.listssrht}/bin/listssrht-api -b ${cfg.listenAddress}:${toString (cfg.lists.port + 100)}";
-      };
       # Receive the mail from Postfix and enqueue them into Redis and PostgreSQL
       extraServices.listssrht-lmtp = {
         wants = [ "postfix.service" ];
@@ -1268,9 +1251,7 @@ in
         OnCalendar = ["daily"];
         AccuracySec = "1h";
       };
-      extraServices.metasrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
+      apiConfig = {
         preStart = "set -x\n" + concatStringsSep "\n\n" (attrValues (mapAttrs (k: s:
           let srvMatch = builtins.match "^([a-z]*)\\.sr\\.ht$" k;
               srv = head srvMatch;
@@ -1282,7 +1263,6 @@ in
               -c "UPDATE oauthclient SET preauthorized = true WHERE client_id = '${s.oauth-client-id}'"
           ''
           ) cfg.settings));
-        serviceConfig.ExecStart = "${pkgs.sourcehut.metasrht}/bin/metasrht-api -b ${cfg.listenAddress}:${toString (cfg.meta.port + 100)}";
       };
       extraConfig = mkMerge [
         {
@@ -1380,11 +1360,6 @@ in
       inherit configIniOfService;
       port = 5003;
       webhooks = true;
-      extraServices.todosrht-api = {
-        serviceConfig.Restart = "always";
-        serviceConfig.RestartSec = "5s";
-        serviceConfig.ExecStart = "${pkgs.sourcehut.todosrht}/bin/todosrht-api -b ${cfg.listenAddress}:${toString (cfg.todo.port + 100)}";
-      };
       extraServices.todosrht-lmtp = {
         wants = [ "postfix.service" ];
         unitConfig.JoinsNamespaceOf = optional cfg.postfix.enable "postfix.service";
diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
index 1776ec8c7bed..ec14946efd02 100644
--- a/nixos/modules/services/misc/sourcehut/service.nix
+++ b/nixos/modules/services/misc/sourcehut/service.nix
@@ -3,6 +3,7 @@ srv:
 , srvsrht ? "${srv}srht" # Because "buildsrht" does not follow that pattern (missing an "s").
 , iniKey ? "${srv}.sr.ht"
 , webhooks ? false
+, apiConfig ? {}
 , extraTimers ? {}
 , mainService ? {}
 , extraServices ? {}
@@ -316,6 +317,29 @@ in
         } mainService ]);
       }
 
+      {
+        "${srvsrht}-api" = baseService "${srvsrht}-api" { } (lib.mkMerge [
+          {
+            description = "sourcehut ${srv}.sr.ht api service";
+            after = [ "${srvsrht}.service" ];
+            wantedBy = [ "${srvsrht}.service" ];
+            partOf = [ "${srvsrht}.service" ];
+            serviceConfig = {
+              Type = "simple";
+              Restart = "always";
+              RestartSec = "5s";
+              ExecStart = "${
+                  pkgs.sourcehut."${srvsrht}"
+                }/bin/${srvsrht}-api -b ${cfg.listenAddress}:${
+                  toString (srvCfg.port + 100)
+                }";
+              StateDirectory = "sourcehut/${srvsrht}";
+            };
+          }
+          apiConfig
+        ]);
+      }
+
       (mkIf webhooks {
         "${srvsrht}-webhooks" = baseService "${srvsrht}-webhooks" {}
           {
