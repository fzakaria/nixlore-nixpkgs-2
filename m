From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/public-inbox: remove spamassassin integration
Date: Mon, 05 Jun 2023 19:14:28 +0000
Message-ID: <236136.patch.eda3d604f58e@nixpkgs.nixlore.dev>
In-Reply-To: <236136@nixpkgs.nixlore.dev>
References: <236136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236136/commits/eda3d604f58ea68da949fec0facda1f80bbd689e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't worked since before this module ended up in Nixpkgs,
because public-inbox-init runs as the public-inbox user, but tries to
install -o spamd.
---
 nixos/modules/services/mail/public-inbox.nix | 52 +-------------------
 1 file changed, 1 insertion(+), 51 deletions(-)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 099997fa9fe9..8bf8cd6eab3a 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -9,9 +9,6 @@ let
   gitIni = pkgs.formats.gitIni { listsAsDuplicateKeys = true; };
   iniAtom = elemAt gitIni.type/*attrsOf*/.functor.wrapped/*attrsOf*/.functor.wrapped/*either*/.functor.wrapped 0;
 
-  useSpamAssassin = cfg.settings.publicinboxmda.spamcheck == "spamc" ||
-                    cfg.settings.publicinboxwatch.spamcheck == "spamc";
-
   publicInboxDaemonOptions = proto: defaultPort: {
     args = mkOption {
       type = with types; listOf str;
@@ -258,12 +255,6 @@ in
     nntp = {
       enable = mkEnableOption (lib.mdDoc "the public-inbox NNTP server");
     } // publicInboxDaemonOptions "nntp" 563;
-    spamAssassinRules = mkOption {
-      type = with types; nullOr path;
-      default = "${cfg.package.sa_config}/user/.spamassassin/user_prefs";
-      defaultText = literalExpression "\${cfg.package.sa_config}/user/.spamassassin/user_prefs";
-      description = lib.mdDoc "SpamAssassin configuration specific to public-inbox.";
-    };
     settings = mkOption {
       description = lib.mdDoc ''
         Settings for the [public-inbox config file](https://public-inbox.org/public-inbox-config.html).
@@ -312,22 +303,6 @@ in
             };
           };
         };
-        options.publicinboxmda.spamcheck = mkOption {
-          type = with types; enum [ "spamc" "none" ];
-          default = "none";
-          description = lib.mdDoc ''
-            If set to spamc, {manpage}`public-inbox-watch(1)` will filter spam
-            using SpamAssassin.
-          '';
-        };
-        options.publicinboxwatch.spamcheck = mkOption {
-          type = with types; enum [ "spamc" "none" ];
-          default = "none";
-          description = lib.mdDoc ''
-            If set to spamc, {manpage}`public-inbox-watch(1)` will filter spam
-            using SpamAssassin.
-          '';
-        };
         options.publicinboxwatch.watchspam = mkOption {
           type = with types; nullOr str;
           default = null;
@@ -357,25 +332,6 @@ in
     openFirewall = mkEnableOption (lib.mdDoc "opening the firewall when using a port option");
   };
   config = mkIf cfg.enable {
-    assertions = [
-      { assertion = config.services.spamassassin.enable || !useSpamAssassin;
-        message = ''
-          public-inbox is configured to use SpamAssassin, but
-          services.spamassassin.enable is false.  If you don't need
-          spam checking, set `services.public-inbox.settings.publicinboxmda.spamcheck' and
-          `services.public-inbox.settings.publicinboxwatch.spamcheck' to null.
-        '';
-      }
-      { assertion = cfg.path != [] || !useSpamAssassin;
-        message = ''
-          public-inbox is configured to use SpamAssassin, but there is
-          no spamc executable in services.public-inbox.path.  If you
-          don't need spam checking, set
-          `services.public-inbox.settings.publicinboxmda.spamcheck' and
-          `services.public-inbox.settings.publicinboxwatch.spamcheck' to null.
-        '';
-      }
-    ];
     services.public-inbox.settings =
       filterAttrsRecursive (n: v: v != null) {
         publicinbox = mapAttrs (n: filterAttrs (n: v: n != "description")) cfg.inboxes;
@@ -514,8 +470,7 @@ in
         { public-inbox-watch = mkMerge [(serviceConfig "watch") {
           inherit (cfg) path;
           wants = [ "public-inbox-init.service" ];
-          requires = [ "public-inbox-init.service" ] ++
-            optional (cfg.settings.publicinboxwatch.spamcheck == "spamc") "spamassassin.service";
+          requires = [ "public-inbox-init.service" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             ExecStart = "${cfg.package}/bin/public-inbox-watch";
@@ -533,11 +488,6 @@ in
           script = ''
             set -ux
             install -D -p ${PI_CONFIG} ${stateDir}/.public-inbox/config
-            '' + optionalString useSpamAssassin ''
-              install -m 0700 -o spamd -d ${stateDir}/.spamassassin
-              ${optionalString (cfg.spamAssassinRules != null) ''
-                ln -sf ${cfg.spamAssassinRules} ${stateDir}/.spamassassin/user_prefs
-              ''}
             '' + concatStrings (mapAttrsToList (name: inbox: ''
               if [ ! -e ${stateDir}/inboxes/${escapeShellArg name} ]; then
                 # public-inbox-init creates an inbox and adds it to a config file.
