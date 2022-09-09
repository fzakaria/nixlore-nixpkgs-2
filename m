From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/keepalived: use replace-secret instead of insecure envsubst
Date: Fri, 09 Sep 2022 10:17:21 +0000
Message-ID: <190470.patch.ba10b3da4301@nixpkgs.nixlore.dev>
In-Reply-To: <190470@nixpkgs.nixlore.dev>
References: <190470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190470/commits/ba10b3da4301b5dfed8d55ae2c6d153a64041ecc
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/keepalived/default.nix         | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 1ab25c879916..59ba20ceebe4 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -264,15 +264,15 @@ in
         '';
       };
 
-      secretFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        example = "/run/keys/keepalived.env";
+      secrets = mkOption {
+        type = types.attrsOf types.path;
+        default = {};
+        example = literalExpression ''          {
+                    secret-foo = "/run/secrets/foo";
+                    secret-bar = "/run/secrets/bar";
+                  }'';
         description = ''
-          Environment variables from this file will be interpolated into the
-          final config file using envsubst with this syntax: <literal>$ENVIRONMENT</literal>
-          or <literal>''${VARIABLE}</literal>.
-          The file should contain lines formatted as <literal>SECRET_VAR=SECRET_VALUE</literal>.
+          Strings in the config file which match the attribute name get replaced by the content of the file given as the value.
           This is useful to avoid putting secrets into the nix store.
         '';
       };
@@ -296,7 +296,10 @@ in
     };
 
     systemd.services.keepalived = let
-      finalConfigFile = if cfg.secretFile == null then keepalivedConf else "/run/keepalived/keepalived.conf";
+      finalConfigFile =
+        if cfg.secrets == {}
+        then keepalivedConf
+        else "/run/keepalived/keepalived.conf";
     in {
       description = "Keepalive Daemon (LVS and VRRP)";
       after = [ "network.target" "network-online.target" "syslog.target" ];
@@ -306,13 +309,15 @@ in
         PIDFile = pidFile;
         KillMode = "process";
         RuntimeDirectory = "keepalived";
-        EnvironmentFile = lib.optional (cfg.secretFile != null) cfg.secretFile;
-        ExecStartPre = lib.optional (cfg.secretFile != null)
-        (pkgs.writeShellScript "keepalived-pre-start" ''
-          umask 077
-          ${pkgs.envsubst}/bin/envsubst -i "${keepalivedConf}" > ${finalConfigFile}
-        '');
-        ExecStart = "${pkgs.keepalived}/sbin/keepalived"
+        ExecStartPre =
+          lib.optional (cfg.secrets != {})
+          (
+            pkgs.writeShellScript "keepalived-pre-start"
+            concatStringsSep "\n"
+            (mapAttrs (name: path: "${pkgs.replace-secret}/bin/replace-secret ${name} ${path} ${finalConfigFile}") cfg.secrets)
+          );
+        ExecStart =
+          "${pkgs.keepalived}/sbin/keepalived"
           + " -f ${finalConfigFile}"
           + " -p ${pidFile}"
           + optionalString cfg.snmp.enable " --snmp";
