From: "Max Audron" <audron@cocaine.farm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/quassel: use DynamicUser and remove quassel user
Date: Fri, 06 Oct 2023 10:16:54 +0000
Message-ID: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
In-Reply-To: <259357@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357/commits/984d97c16f0e520fac93ed94414e93015f813e6b
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run the service using systemd's DynamicUser and change the default
dataDir for quassel to be the systemd created StateDirectory
`/var/lib/quassel`

Also removed the quassel user and group and associated IDs
---
 .../manual/release-notes/rl-2311.section.md   |  6 +++
 nixos/modules/misc/ids.nix                    |  4 +-
 nixos/modules/services/networking/quassel.nix | 51 +++++++------------
 3 files changed, 27 insertions(+), 34 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index a0431eeff051..abbc11b3aea7 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -373,6 +373,12 @@
   authentication settings can now be set declarative when
   `services.quassel.settings.useDeclarativeConfig` is enabled.
 
+- Removed the `quassel` user and group of the `services.quassel` module. The
+  module now uses a systemd DynamicUser with the same name. This required moving
+  the default `services.quassel.settings.dataDir` to `/var/lib/quassel` to use
+  the systemd StateDirectory. You may need to move your data to the new location
+  or set a custom dataDir.
+
 ## Other Notable Changes {#sec-release-23.11-notable-changes}
 
 - A new option `system.switch.enable` was added. By default, this is option is
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 18928a6bf21b..4ec6d82ee99b 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -126,7 +126,7 @@ in
       activemq = 86;
       gnunet = 87;
       oidentd = 88;
-      quassel = 89;
+      #quassel = 89; # dynamically allocated as of PR#259357
       amule = 90;
       minidlna = 91;
       elasticsearch = 92;
@@ -451,7 +451,7 @@ in
       activemq = 86;
       gnunet = 87;
       oidentd = 88;
-      quassel = 89;
+      #quassel = 89; # dynamically allocated as of PR#259357
       amule = 90;
       minidlna = 91;
       elasticsearch = 92;
diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
index 34a284760826..7c712022a6b7 100644
--- a/nixos/modules/services/networking/quassel.nix
+++ b/nixos/modules/services/networking/quassel.nix
@@ -6,7 +6,6 @@ let
   cfg = config.services.quassel;
   opt = options.services.quassel;
   quassel = cfg.package;
-  user = if cfg.user != null then cfg.user else "quassel";
 in
 
 {
@@ -22,10 +21,12 @@ in
       package = lib.mkPackageOptionMD pkgs "quasselDaemon" { };
 
       user = mkOption {
-        default = null;
-        type = types.nullOr types.str;
+        type = types.str;
+        default = "quassel";
         description = lib.mdDoc ''
-          The existing user the Quassel daemon should run as. If left empty, a default "quassel" user will be created.
+          The user the Quassel daemon should run as. By default a systemd DynamicUser
+          is used with the name specified here. DynamicUser functionality will be
+          automatically disabled if the specified user already exists.
         '';
       };
 
@@ -73,13 +74,16 @@ in
             };
 
             dataDir = mkOption {
-              default = "/home/${user}/.config/quassel-irc.org";
-              defaultText = literalExpression ''
-                "/home/''${config.${opt.user}}/.config/quassel-irc.org"
-              '';
               type = types.path;
+              default = "/var/lib/quassel";
               description = lib.mdDoc ''
                 The directory holding configuration files, the SQlite database and the SSL Cert.
+                The default directory will be created by systemd using StateDirectory
+
+                ::: {note}
+                If set to a custom directory you might have to create a user and adjust the
+                user used in {option}`services.quassel.user`.
+                :::
               '';
             };
 
@@ -259,7 +263,7 @@ in
                       ```
                       :::
                     '';
-                    default = {};
+                    default = { };
                     type = types.submodule {
                       options = {
                         username = mkOption {
@@ -424,26 +428,6 @@ in
       }
     ];
 
-    users.users = optionalAttrs (cfg.user == null) {
-      quassel = {
-        name = "quassel";
-        description = "Quassel IRC client daemon";
-        group = "quassel";
-        uid = config.ids.uids.quassel;
-      };
-    };
-
-    users.groups = optionalAttrs (cfg.user == null) {
-      quassel = {
-        name = "quassel";
-        gid = config.ids.gids.quassel;
-      };
-    };
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.settings.dataDir}' - ${user} - - -"
-    ];
-
     systemd.services.quassel =
       {
         description = "Quassel IRC client daemon";
@@ -479,14 +463,18 @@ in
 
             # SSL
             ++ optional cfg.settings.ssl.required "--require-ssl"
-            ++ optional (cfg.settings.ssl.certFile != null) "--ssl-cert=$CREDENTIALS_DIRECTORY/certfile"
-            ++ optional (cfg.settings.ssl.keyFile != null) "--ssl-key=$CREDENTIALS_DIRECTORY/keyfile"
+            ++ optional (cfg.settings.ssl.certFile != null) "--ssl-cert=%d/certfile"
+            ++ optional (cfg.settings.ssl.keyFile != null) "--ssl-key=%d/keyfile"
             ));
 
             LoadCredential =
               optional (cfg.settings.ssl.certFile != null) "certfile:${cfg.settings.ssl.certFile}"
               ++ optional (cfg.settings.ssl.keyFile != null) "keyfile:${cfg.settings.ssl.keyFile}";
 
+            DynamicUser = true;
+            User = cfg.user;
+            StateDirectory = "quassel";
+
             ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
 
             EnvironmentFile = mkIf
@@ -509,7 +497,6 @@ in
               "AUTH_LDAP_UID_ATTRIBUTE=${cfg.settings.auth.ldap.uidAttribute}"
             ] ++ optional (cfg.settings.auth.ldap.bindPassword != null) "AUTH_LDAP_BIND_PASSWORD=${cfg.settings.auth.ldap.bindPassword}"
             ));
-            User = user;
           };
       };
   };
