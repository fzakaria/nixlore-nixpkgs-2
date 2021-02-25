From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Create registration file manually, require port to be set
Date: Thu, 25 Feb 2021 22:37:04 +0000
Message-ID: <114419.patch.e0568f6ed814@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419/commits/e0568f6ed814de31506f6091e47741f20e0ed8ec
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/matrix-appservices/as-formats.nix    | 112 +++++++++---------
 .../misc/matrix-appservices/as-options.nix    |  70 ++++++++---
 .../misc/matrix-appservices/default.nix       |  39 +++---
 3 files changed, 129 insertions(+), 92 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
index 9791508966cc..86b1930e366f 100644
--- a/nixos/modules/services/misc/matrix-appservices/as-formats.nix
+++ b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
@@ -1,4 +1,4 @@
-{ systemConfig, asConfig, lib, pkgs, ... }:
+{ name, systemConfig, asConfig, lib, pkgs, ... }:
 
 with lib;
 let
@@ -10,20 +10,7 @@ let
   command = "${package}/bin/${pname}";
 
   mautrix = {
-    registerScript = ''
-      ${command} --generate-registration \
-        --config=$SETTINGS_FILE \
-        --registration=$REGISTRATION_FILE
-    '';
-
-    # mautrix stores the registration tokens in the config file
     startupScript = ''
-      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
-      yq -s '.[0].appservice.as_token = .[1].as_token
-        | .[0].appservice.hs_token = .[1].hs_token
-        | .[0]' $SETTINGS_FILE.tmp $REGISTRATION_FILE \
-        > $SETTINGS_FILE
-
       ${command} --config=$SETTINGS_FILE \
         --registration=$REGISTRATION_FILE
     '';
@@ -34,10 +21,23 @@ let
         domain = homeserverDomain;
       };
 
-      appservice.state_store_path = "$DIR/mx-state.json";
+      appservice = with asConfig; {
+        address = "http://${host}:${toString port}";
+
+        hostname = host;
+        inherit port;
+
+        state_store_path = "$DIR/mx-state.json";
+        # mautrix stores the registration tokens in the config file
+        as_token = "$AS_TOKEN";
+        hs_token = "$HS_TOKEN";
+      };
 
-      bridge.permissions = {
-        ${homeserverDomain} = "user";
+      bridge = {
+        username_template = "${name}_{userid}";
+        permissions = {
+          ${homeserverDomain} = "user";
+        };
       };
     };
   };
@@ -51,52 +51,58 @@ in
   };
 
   matrix-appservice = {
-    registerScript = ''
-      url=$(cat $SETTINGS_FILE | yq .appserviceUrl)
-      if [ -z $url ]; then
-        url="http://localhost:$(cat $SETTINGS_FILE | yq .appservicePort)"
-      fi
-      ${command} --generate-registration \
-        --config=$SETTINGS_FILE --url="$url" \
-        --file=$REGISTRATION_FILE
-    '';
-
     startupScript = ''
-      port=$(cat $SETTINGS_FILE | yq .appservicePort)
-      ${command} --config=$SETTINGS_FILE --url="$url" \
-        --port=$port --file=$REGISTRATION_FILE
+      ${command} \
+        --config=$SETTINGS_FILE \
+        --port=$(echo ${asConfig.listenAddress} | sed 's/.*://') \
+        --file=$REGISTRATION_FILE
     '';
 
     description = ''
       For bridges based on the matrix-appservice-bridge library. The settings for these
       bridges are NOT configured automatically, because of the various differences
-      between them. And you must set appservicePort(and optionally apserviceURL)
-      in the settings to pass to the bridge - these settings are not usually part of the config file.
+      between them.
     '';
   };
 
   mx-puppet = {
-    preStart = ''
-      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
-      yq -s '.[0] * .[1]' \
-        ${package.src}/sample.config.yaml $SETTINGS_FILE.tmp > $SETTINGS_FILE
-    '';
-
-    registerScript = ''
-      ${command} \
-        --register \
-        --config=$SETTINGS_FILE \
-        --registration-file=$REGISTRATION_FILE
-    '';
-
     startupScript = ''
       ${command} \
         --config=$SETTINGS_FILE \
         --registration-file=$REGISTRATION_FILE
     '';
 
+    registrationData =
+      let
+        # mx-puppet virtual users are always created based on the package name
+        botName = removePrefix "mx-puppet-" pname;
+      in
+      {
+        id = "${botName}-puppet";
+        sender_localpart = "_${botName}puppet_bot";
+        protocols = [ ];
+        "de.sorunome.msc2409.push_ephemeral" = true;
+        namespaces = {
+          rooms = [ ];
+          users = [
+            {
+              regex = "@_${botName}puppet_.*:${homeserverDomain}";
+              exclusive = true;
+            }
+          ];
+          aliases = [
+            {
+              regex = "#_${botName}puppet_.*:${homeserverDomain}";
+              exclusive = true;
+            }
+          ];
+        };
+      };
+
     settings = {
       bridge = {
+        inherit (asConfig) port;
+        bindAddress = asConfig.host;
         domain = homeserverDomain;
         homeserverUrl = homeserverURL;
       };
@@ -122,24 +128,14 @@ in
   };
 
   mautrix-go = {
-    inherit (mautrix) registerScript startupScript;
-
-    preStart = ''
-      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
-      yq -s '.[0] * .[1]' \
-        ${package.src}/example-config.yaml $SETTINGS_FILE.tmp > $SETTINGS_FILE
-    '';
+    inherit (mautrix) startupScript;
 
     settings = recursiveUpdate mautrix.settings {
+      bridge.username_template = "${name}_{{.}}";
       appservice.database = {
         type = "sqlite3";
         uri = "$DIR/database.db";
       };
-      bridge.permissions = {
-        # override defaults
-        "@admin:example.com" = "relaybot";
-        "example.com" = "relaybot";
-      };
     };
 
     description = ''
@@ -150,8 +146,6 @@ in
   };
 
   mautrix-python = {
-    inherit (mautrix) registerScript;
-
     settings = recursiveUpdate mautrix.settings {
       appservice.database = "sqlite:///$DIR/database.db";
     };
diff --git a/nixos/modules/services/misc/matrix-appservices/as-options.nix b/nixos/modules/services/misc/matrix-appservices/as-options.nix
index 032453dcb0e1..2afbbbf99815 100644
--- a/nixos/modules/services/misc/matrix-appservices/as-options.nix
+++ b/nixos/modules/services/misc/matrix-appservices/as-options.nix
@@ -1,9 +1,12 @@
 { systemConfig, lib, pkgs, ... }:
 with lib;
-types.submodule ({ config, ... }:
+types.submodule ({ config, name, ... }:
   let
+    inherit (systemConfig.services.matrix-appservices)
+      homeserverDomain;
+
     asFormats = (import ./as-formats.nix) {
-      inherit lib pkgs systemConfig;
+      inherit name lib pkgs systemConfig;
       asConfig = config;
     };
     asFormat = asFormats.${config.format};
@@ -32,7 +35,7 @@ types.submodule ({ config, ... }:
         example = "pkgs.mautrix-whatsapp";
         description = ''
           The package for the appservice. Used by formats except 'other'.
-          This is unecessary if startupScript and registerScript is set.
+          This is unecessary if startupScript is set.
         '';
       };
 
@@ -51,8 +54,11 @@ types.submodule ({ config, ... }:
         '';
         description = ''
           Appservice configuration as a Nix attribute set.
-          All environment variables will be substituted,
-          including $DIR which refers to the appservice's data directory.
+          All environment variables will be substituted.
+          Including:
+            - $DIR which refers to the appservice's data directory.
+            - $AS_TOKEN, $HS_TOKEN which refers to the Appservice and
+                Homeserver registration tokens.
 
           Secret tokens, should be specified in serviceConfig.EnvironmentFile
           instead of this world-readable attribute set.
@@ -63,32 +69,58 @@ types.submodule ({ config, ... }:
         '';
       };
 
-      preStart = mkOption {
-        type = types.str;
-        default = asFormat.preStart or "";
+      registrationData = mkOption {
+        type = settingsFormat.type;
+        default = asFormat.registrationData or {
+          namespaces = {
+            users = [
+              {
+                regex = "@${name}_.*:${homeserverDomain}";
+                exclusive = true;
+              }
+              {
+                regex = "@${name}bot:${homeserverDomain}";
+                exclusive = true;
+              }
+            ];
+          };
+        };
+        defaultText = ''
+          Reserve usernames under the homeserver that start with
+          this appservice's name followed by an _ or "bot"
+        '';
         description = ''
-          Script that is run right before registration and startup.
-          The settings file will be available as $SETTINGS_FILE
+          Data to set in the registration file for the appservice. The default
+          set or the format should usually deal with this.
         '';
       };
 
-      startupScript = mkOption {
+      host = mkOption {
         type = types.str;
-        default = asFormat.startupScript or "";
+        default = "localhost";
         description = ''
-          Script that starts the appservice.
-          The settings file will be available as $SETTINGS_FILE
-          and the registration file as $REGISTRATION_FILE
+          The host the appservice will listen on.
+          Will need to specified in config, but most formats will do it for you using
+          this option.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        description = ''
+          The port the appservice will listen on.
+          Will need to specified in config, but most formats will do it for you using
+          this option.
         '';
       };
 
-      registerScript = mkOption {
+      startupScript = mkOption {
         type = types.str;
-        default = asFormat.registerScript or "";
+        default = asFormat.startupScript or "";
         description = ''
-          Script that registers the appservice using the settings.
+          Script that starts the appservice.
           The settings file will be available as $SETTINGS_FILE
-          and the registration file must be saved to $REGISTRATION_FILE
+          and the registration file as $REGISTRATION_FILE
         '';
       };
 
diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
index 254144bd0903..56f8f96c943c 100644
--- a/nixos/modules/services/misc/matrix-appservices/default.nix
+++ b/nixos/modules/services/misc/matrix-appservices/default.nix
@@ -17,6 +17,15 @@ let
       settingsData = settingsFormat.generate "config.json" settings;
       settingsFile = "${dataDir}/config.json";
       serviceDeps = [ "network-online.target" ] ++ serviceDependencies;
+
+      registrationContent = {
+        id = name;
+        url =  "http://${host}:${toString port}";
+        as_token = "$AS_TOKEN";
+        hs_token = "$HS_TOKEN";
+        sender_localpart = "$SENDER_LOCALPART";
+        rate_limited = false;
+      } // registrationData;
     in
     {
       description = "A matrix appservice for ${name}.";
@@ -35,22 +44,24 @@ let
       };
 
       preStart = ''
-        ${pkgs.envsubst}/bin/envsubst \
-          -i ${settingsData} \
-          -o ${settingsFile}
+        if [ ! -f ${registrationFile} ]; then
+          AS_TOKEN=$(cat /proc/sys/kernel/random/uuid) \
+          HS_TOKEN=$(cat /proc/sys/kernel/random/uuid) \
+          SENDER_LOCALPART=$(cat /proc/sys/kernel/random/uuid) \
+          ${pkgs.envsubst}/bin/envsubst \
+            -i ${settingsFormat.generate "config.json" registrationContent} \
+            -o ${registrationFile}
+
+          chmod 640 ${registrationFile}
+        fi
+
+        AS_TOKEN=$(cat ${registrationFile} | yq .as_token | tr -d '"') \
+        HS_TOKEN=$(cat ${registrationFile} | yq .hs_token | tr -d '"') \
+        ${pkgs.envsubst}/bin/envsubst -i ${settingsData} -o ${settingsFile}
         chmod 640 ${settingsFile}
-
-        ${optionalString (registerScript != "") ''
-          if [ ! -f ${registrationFile} ]; then
-            ${preStart}
-            ${registerScript}
-            chmod 640 ${registrationFile}
-          fi
-        ''}
       '';
 
       script = ''
-        ${preStart}
         ${startupScript}
       '';
 
@@ -59,6 +70,7 @@ let
         Restart = "always";
 
         ProtectSystem = "strict";
+        PrivateTmp = true;
         ProtectHome = true;
         ProtectKernelTunables = true;
         ProtectKernelModules = true;
@@ -66,7 +78,6 @@ let
 
         User = "matrix-as-${name}";
         Group = "matrix-as-${name}";
-        PrivateTmp = true;
         WorkingDirectory = dataDir;
         StateDirectory = "${baseNameOf dataDir}";
         StateDirectoryMode = "0750";
@@ -155,7 +166,7 @@ in
     services = mkIf cfg.addRegistrationFiles {
       matrix-synapse.app_service_config_files = mkIf (cfg.homeserver == "matrix-synapse")
         (mapAttrsToList (n: _: "/var/lib/matrix-as-${n}/${n}-registration.yaml")
-          (filterAttrs (_: v: v.registerScript != "") cfg.services));
+          (filterAttrs (_: v: v.registrationData != { }) cfg.services));
     };
   };
 
