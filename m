From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: make state directory configurable
Date: Mon, 27 Sep 2021 16:32:32 +0000
Message-ID: <139645.patch.12ac8877bd7d@nixpkgs.nixlore.dev>
In-Reply-To: <139645@nixpkgs.nixlore.dev>
References: <139645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139645/commits/12ac8877bd7d088dd74cab18ea94baca649e002f
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposes the directory where vaultwarden will keep its state as an
option (useful if e.g. /var/lib is not kept between reboots). While it
is currently possible to override the required options without adjusting
the module, it is somewhat awkward.
---
 .../services/security/vaultwarden/default.nix     | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index d28ea61e66aa..b2f1dff33347 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -25,7 +25,7 @@ let
       configEnv = listToAttrs (concatLists (mapAttrsToList (name: value:
         if value != null then [ (nameValuePair (nameToEnvVar name) (if isBool value then boolToString value else toString value)) ] else []
       ) cfg.config));
-    in { DATA_FOLDER = "/var/lib/bitwarden_rs"; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
+    in { DATA_FOLDER = cfg.stateDir; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
       WEB_VAULT_FOLDER = "${cfg.webVaultPackage}/share/vaultwarden/vault";
     } // configEnv;
 
@@ -57,6 +57,14 @@ in {
       '';
     };
 
+    stateDir = mkOption {
+      type = str;
+      default = "/var/lib/bitwarden_rs";
+      description = ''
+        The directury in which vaultwarden will keep its state.
+      '';
+    };
+
     config = mkOption {
       type = attrsOf (nullOr (oneOf [ bool int str ]));
       default = {};
@@ -145,7 +153,8 @@ in {
         ProtectHome = "true";
         ProtectSystem = "strict";
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-        StateDirectory = "bitwarden_rs";
+        # required in case stateDir is outside /var/lib
+        ReadWritePaths = [ cfg.stateDir ];
       };
       wantedBy = [ "multi-user.target" ];
     };
@@ -154,7 +163,7 @@ in {
       aliases = [ "backup-bitwarden_rs" ];
       description = "Backup vaultwarden";
       environment = {
-        DATA_FOLDER = "/var/lib/bitwarden_rs";
+        DATA_FOLDER = cfg.stateDir;
         BACKUP_FOLDER = cfg.backupDir;
       };
       path = with pkgs; [ sqlite ];
