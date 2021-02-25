From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/matrix-appservices: init module for bridges Creates a universal module for matrix appservices. Different formats are designed to cover the standard libraries most appservice's use. The module comes down to three scripts that are run for registration, startup, and before both actions.
Date: Thu, 25 Feb 2021 22:37:03 +0000
Message-ID: <114419.patch.bb152159e12e@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419/commits/bb152159e12e6d90020ea670f72a1128adc447f9
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Flakebi <flakebi@t-online.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../misc/matrix-appservices/as-formats.nix    | 167 ++++++++++++++++++
 .../misc/matrix-appservices/as-options.nix    | 112 ++++++++++++
 .../misc/matrix-appservices/default.nix       | 164 +++++++++++++++++
 4 files changed, 444 insertions(+)
 create mode 100644 nixos/modules/services/misc/matrix-appservices/as-formats.nix
 create mode 100644 nixos/modules/services/misc/matrix-appservices/as-options.nix
 create mode 100644 nixos/modules/services/misc/matrix-appservices/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3cc9ea88e17b..506c80886456 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -555,6 +555,7 @@
   ./services/misc/matrix-appservice-irc.nix
   ./services/misc/matrix-synapse.nix
   ./services/misc/mautrix-facebook.nix
+  ./services/misc/matrix-appservices/default.nix
   ./services/misc/mautrix-telegram.nix
   ./services/misc/mbpfan.nix
   ./services/misc/mediatomb.nix
diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
new file mode 100644
index 000000000000..9791508966cc
--- /dev/null
+++ b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
@@ -0,0 +1,167 @@
+{ systemConfig, asConfig, lib, pkgs, ... }:
+
+with lib;
+let
+  inherit (systemConfig.services.matrix-appservices)
+    homeserverURL
+    homeserverDomain;
+  package = asConfig.package;
+  pname = getName package;
+  command = "${package}/bin/${pname}";
+
+  mautrix = {
+    registerScript = ''
+      ${command} --generate-registration \
+        --config=$SETTINGS_FILE \
+        --registration=$REGISTRATION_FILE
+    '';
+
+    # mautrix stores the registration tokens in the config file
+    startupScript = ''
+      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
+      yq -s '.[0].appservice.as_token = .[1].as_token
+        | .[0].appservice.hs_token = .[1].hs_token
+        | .[0]' $SETTINGS_FILE.tmp $REGISTRATION_FILE \
+        > $SETTINGS_FILE
+
+      ${command} --config=$SETTINGS_FILE \
+        --registration=$REGISTRATION_FILE
+    '';
+
+    settings = {
+      homeserver = {
+        address = homeserverURL;
+        domain = homeserverDomain;
+      };
+
+      appservice.state_store_path = "$DIR/mx-state.json";
+
+      bridge.permissions = {
+        ${homeserverDomain} = "user";
+      };
+    };
+  };
+
+in
+{
+  other = {
+    description = ''
+      No defaults will be set.
+    '';
+  };
+
+  matrix-appservice = {
+    registerScript = ''
+      url=$(cat $SETTINGS_FILE | yq .appserviceUrl)
+      if [ -z $url ]; then
+        url="http://localhost:$(cat $SETTINGS_FILE | yq .appservicePort)"
+      fi
+      ${command} --generate-registration \
+        --config=$SETTINGS_FILE --url="$url" \
+        --file=$REGISTRATION_FILE
+    '';
+
+    startupScript = ''
+      port=$(cat $SETTINGS_FILE | yq .appservicePort)
+      ${command} --config=$SETTINGS_FILE --url="$url" \
+        --port=$port --file=$REGISTRATION_FILE
+    '';
+
+    description = ''
+      For bridges based on the matrix-appservice-bridge library. The settings for these
+      bridges are NOT configured automatically, because of the various differences
+      between them. And you must set appservicePort(and optionally apserviceURL)
+      in the settings to pass to the bridge - these settings are not usually part of the config file.
+    '';
+  };
+
+  mx-puppet = {
+    preStart = ''
+      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
+      yq -s '.[0] * .[1]' \
+        ${package.src}/sample.config.yaml $SETTINGS_FILE.tmp > $SETTINGS_FILE
+    '';
+
+    registerScript = ''
+      ${command} \
+        --register \
+        --config=$SETTINGS_FILE \
+        --registration-file=$REGISTRATION_FILE
+    '';
+
+    startupScript = ''
+      ${command} \
+        --config=$SETTINGS_FILE \
+        --registration-file=$REGISTRATION_FILE
+    '';
+
+    settings = {
+      bridge = {
+        domain = homeserverDomain;
+        homeserverUrl = homeserverURL;
+      };
+      database.filename = "$DIR/database.db";
+      provisioning.whitelist = [ "@.*:${homeserverDomain}" ];
+      relay.whitelist = [ "@.*:${homeserverDomain}" ];
+      selfService.whitelist = [ "@.*:${homeserverDomain}" ];
+      logging = {
+        lineDateFormat = "";
+        files = [ ];
+      };
+    };
+
+    serviceConfig.WorkingDirectory =
+      "${package}/lib/node_modules/${pname}";
+
+    description = ''
+      For bridges based on the mx-puppet-bridge library. The settings will be
+      configured to use a sqlite database. Make sure to override database.filename,
+      if you plan to use another database.
+    '';
+
+  };
+
+  mautrix-go = {
+    inherit (mautrix) registerScript startupScript;
+
+    preStart = ''
+      mv $SETTINGS_FILE $SETTINGS_FILE.tmp
+      yq -s '.[0] * .[1]' \
+        ${package.src}/example-config.yaml $SETTINGS_FILE.tmp > $SETTINGS_FILE
+    '';
+
+    settings = recursiveUpdate mautrix.settings {
+      appservice.database = {
+        type = "sqlite3";
+        uri = "$DIR/database.db";
+      };
+      bridge.permissions = {
+        # override defaults
+        "@admin:example.com" = "relaybot";
+        "example.com" = "relaybot";
+      };
+    };
+
+    description = ''
+      The settings are configured to use a sqlite database. The startupScript will
+      create a new config file on every run to set the tokens, because mautrix
+      requires them to be in the config file.
+    '';
+  };
+
+  mautrix-python = {
+    inherit (mautrix) registerScript;
+
+    settings = recursiveUpdate mautrix.settings {
+      appservice.database = "sqlite:///$DIR/database.db";
+    };
+
+    startupScript = optionalString (package ? alembic)
+      "${package.alembic}/bin/alembic -x config=$SETTINGS_FILE upgrade head\n"
+    + mautrix.startupScript;
+    description = ''
+      Same properties as mautrix-go. This will also upgrade the database on every run
+    '';
+  };
+
+}
diff --git a/nixos/modules/services/misc/matrix-appservices/as-options.nix b/nixos/modules/services/misc/matrix-appservices/as-options.nix
new file mode 100644
index 000000000000..032453dcb0e1
--- /dev/null
+++ b/nixos/modules/services/misc/matrix-appservices/as-options.nix
@@ -0,0 +1,112 @@
+{ systemConfig, lib, pkgs, ... }:
+with lib;
+types.submodule ({ config, ... }:
+  let
+    asFormats = (import ./as-formats.nix) {
+      inherit lib pkgs systemConfig;
+      asConfig = config;
+    };
+    asFormat = asFormats.${config.format};
+    settingsFormat = pkgs.formats.json { };
+  in
+  {
+    options = rec {
+
+      format = mkOption {
+        type = types.enum (mapAttrsToList (n: _: n) asFormats);
+        default = "other";
+        description = ''
+          Format of the appservice, used to set option defaults for appservice.
+          This is usually determined by the library the appservice is based on.
+
+          Below are descriptions for each format
+
+        '' + (concatStringsSep "\n" (mapAttrsToList
+          (n: v: "${n}: ${v.description}")
+          asFormats));
+      };
+
+      package = mkOption {
+        type = types.nullOr types.package;
+        default = null;
+        example = "pkgs.mautrix-whatsapp";
+        description = ''
+          The package for the appservice. Used by formats except 'other'.
+          This is unecessary if startupScript and registerScript is set.
+        '';
+      };
+
+      settings = mkOption rec {
+        type = settingsFormat.type;
+        apply = recursiveUpdate default;
+        default = asFormat.settings or { };
+        defaultText = "Format will attempt to configure database and allow homeserver users";
+        example = literalExpression ''
+          {
+            bridge = {
+              domain = "public-domain.tld";
+              homeserverUrl = "http://public-domain.tld:8008";
+            };
+          }
+        '';
+        description = ''
+          Appservice configuration as a Nix attribute set.
+          All environment variables will be substituted,
+          including $DIR which refers to the appservice's data directory.
+
+          Secret tokens, should be specified in serviceConfig.EnvironmentFile
+          instead of this world-readable attribute set.
+
+          Configuration options should match those described as per your appservice's settings
+          Check out the confg sample for this.
+
+        '';
+      };
+
+      preStart = mkOption {
+        type = types.str;
+        default = asFormat.preStart or "";
+        description = ''
+          Script that is run right before registration and startup.
+          The settings file will be available as $SETTINGS_FILE
+        '';
+      };
+
+      startupScript = mkOption {
+        type = types.str;
+        default = asFormat.startupScript or "";
+        description = ''
+          Script that starts the appservice.
+          The settings file will be available as $SETTINGS_FILE
+          and the registration file as $REGISTRATION_FILE
+        '';
+      };
+
+      registerScript = mkOption {
+        type = types.str;
+        default = asFormat.registerScript or "";
+        description = ''
+          Script that registers the appservice using the settings.
+          The settings file will be available as $SETTINGS_FILE
+          and the registration file must be saved to $REGISTRATION_FILE
+        '';
+      };
+
+      serviceConfig = mkOption rec {
+        type = types.attrs;
+        apply = x: default // x;
+        default = asFormat.serviceConfig or { };
+        description = ''
+          Overrides for settings in the service's serviceConfig
+        '';
+      };
+
+      serviceDependencies = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = ''
+          Services started before this appservice
+        '';
+      };
+    };
+  })
diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
new file mode 100644
index 000000000000..254144bd0903
--- /dev/null
+++ b/nixos/modules/services/misc/matrix-appservices/default.nix
@@ -0,0 +1,164 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.matrix-appservices;
+  asOpts = import ./as-options.nix {
+    inherit lib pkgs;
+    systemConfig = config;
+  };
+  mkService = name: opts:
+    with opts;
+    let
+      settingsFormat = pkgs.formats.json { };
+      dataDir = "/var/lib/matrix-as-${name}";
+      registrationFile = "${dataDir}/${name}-registration.yaml";
+      # Replace all references to $DIR to the dat directory
+      settingsData = settingsFormat.generate "config.json" settings;
+      settingsFile = "${dataDir}/config.json";
+      serviceDeps = [ "network-online.target" ] ++ serviceDependencies;
+    in
+    {
+      description = "A matrix appservice for ${name}.";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = serviceDeps;
+      after = serviceDeps;
+      # Appservices don't need synapse up, but synapse exists if registration files are missing
+      before = mkIf (cfg.homeserver != null) [ "${cfg.homeserver}.service" ];
+
+      path = [ pkgs.yq ];
+      environment = {
+        DIR = dataDir;
+        SETTINGS_FILE = settingsFile;
+        REGISTRATION_FILE = registrationFile;
+      };
+
+      preStart = ''
+        ${pkgs.envsubst}/bin/envsubst \
+          -i ${settingsData} \
+          -o ${settingsFile}
+        chmod 640 ${settingsFile}
+
+        ${optionalString (registerScript != "") ''
+          if [ ! -f ${registrationFile} ]; then
+            ${preStart}
+            ${registerScript}
+            chmod 640 ${registrationFile}
+          fi
+        ''}
+      '';
+
+      script = ''
+        ${preStart}
+        ${startupScript}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+
+        User = "matrix-as-${name}";
+        Group = "matrix-as-${name}";
+        PrivateTmp = true;
+        WorkingDirectory = dataDir;
+        StateDirectory = "${baseNameOf dataDir}";
+        StateDirectoryMode = "0750";
+        UMask = 0027;
+      } // opts.serviceConfig;
+    };
+
+in
+{
+  options = {
+    services.matrix-appservices = {
+      services = mkOption {
+        type = types.attrsOf asOpts;
+        default = { };
+        example = literalExpression ''
+          whatsapp = {
+            format = "mautrix-go";
+            package = pkgs.mautrix-whatsapp;
+          };
+        '';
+        description = ''
+          Appservices to setup.
+          Each appservice will be started as a systemd service with the prefix matrix-as.
+          And its data will be stored in /var/lib/matrix-as-name.
+        '';
+      };
+
+      homeserver = mkOption {
+        type = types.enum [ "matrix-synapse" null ];
+        default = "matrix-synapse";
+        description = ''
+          The homeserver software the appservices connect to. This will ensure appservices
+          start after the homeserver and it will be used by the addRegistrationFiles option.
+        '';
+      };
+
+      homeserverURL = mkOption {
+        type = types.str;
+        default = "https://${cfg.homeserverDomain}";
+        description = ''
+          URL of the homeserver the apservices connect to
+        '';
+      };
+
+      homeserverDomain = mkOption {
+        type = types.str;
+        default = if config.networking.domain != null then config.networking.domain else "";
+        defaultText = "\${config.networking.domain}";
+        description = ''
+          Domain of the homeserver the appservices connect to
+        '';
+      };
+
+      addRegistrationFiles = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to add the application service registration files to the homeserver configuration.
+          It is recommended to verify appservice files, located in /var/lib/matrix-as-*, before adding them
+        '';
+      };
+    };
+  };
+
+  config = mkIf (cfg.services != { }) {
+
+    assertions = mapAttrsToList
+      (n: v: {
+        assertion = v.format == "other" || v.package != null;
+        message = "A package must be provided if a custom format is set";
+      })
+      cfg.services;
+
+    users.users = mapAttrs' (n: v: nameValuePair "matrix-as-${n}" {
+      group = "matrix-as-${n}";
+      isSystemUser = true;
+    }) cfg.services;
+    users.groups = mapAttrs' (n: v: nameValuePair "matrix-as-${n}" { }) cfg.services;
+
+    # Create a service for each appservice
+    systemd.services = (mapAttrs' (n: v: nameValuePair "matrix-as-${n}" (mkService n v)) cfg.services) // {
+      # Add the matrix service to the groups of all appservices to give access to the registration file
+      matrix-synapse.serviceConfig.SupplementaryGroups = mapAttrsToList (n: v: "matrix-as-${n}") cfg.services;
+    };
+
+    services = mkIf cfg.addRegistrationFiles {
+      matrix-synapse.app_service_config_files = mkIf (cfg.homeserver == "matrix-synapse")
+        (mapAttrsToList (n: _: "/var/lib/matrix-as-${n}/${n}-registration.yaml")
+          (filterAttrs (_: v: v.registerScript != "") cfg.services));
+    };
+  };
+
+  meta.maintainers = with maintainers; [ pacman99 Flakebi ];
+
+}
