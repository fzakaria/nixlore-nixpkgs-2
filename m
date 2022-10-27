From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: huge rewrite/refactor
Date: Thu, 27 Oct 2022 10:29:27 +0000
Message-ID: <198040.patch.af554a9c1380@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040/commits/af554a9c13803f9b1f06121d44760ac407b6a444
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/mattermost.nix  | 427 +++++++-----------
 nixos/tests/mattermost.nix                    | 235 +++++-----
 pkgs/servers/mattermost/default.nix           |   2 +-
 3 files changed, 273 insertions(+), 391 deletions(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 71292c47d63a..3a96628014cc 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -3,140 +3,105 @@
 with lib;
 
 let
-
   cfg = config.services.mattermost;
 
-  database = "postgres://${cfg.localDatabaseUser}:${cfg.localDatabasePassword}@localhost:5432/${cfg.localDatabaseName}?sslmode=disable&connect_timeout=10";
-
-  postgresPackage = config.services.postgresql.package;
-
-  createDb = {
-    statePath ? cfg.statePath,
-    localDatabaseUser ? cfg.localDatabaseUser,
-    localDatabasePassword ? cfg.localDatabasePassword,
-    localDatabaseName ? cfg.localDatabaseName,
-    useSudo ? true
-  }: ''
-    if ! test -e ${escapeShellArg "${statePath}/.db-created"}; then
-      ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
-        ${postgresPackage}/bin/psql postgres -c \
-          "CREATE ROLE ${localDatabaseUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${localDatabasePassword}'"
-      ${lib.optionalString useSudo "${pkgs.sudo}/bin/sudo -u ${escapeShellArg config.services.postgresql.superUser} \\"}
-        ${postgresPackage}/bin/createdb \
-          --owner ${escapeShellArg localDatabaseUser} ${escapeShellArg localDatabaseName}
-      touch ${escapeShellArg "${statePath}/.db-created"}
-    fi
-  '';
-
-  mattermostPluginDerivations = with pkgs;
-    map (plugin: stdenv.mkDerivation {
-      name = "mattermost-plugin";
-      installPhase = ''
-        mkdir -p $out/share
-        cp ${plugin} $out/share/plugin.tar.gz
-      '';
-      dontUnpack = true;
-      dontPatch = true;
-      dontConfigure = true;
-      dontBuild = true;
-      preferLocalBuild = true;
-    }) cfg.plugins;
-
-  mattermostPlugins = with pkgs;
-    if mattermostPluginDerivations == [] then null
-    else stdenv.mkDerivation {
-      name = "${cfg.package.name}-plugins";
-      nativeBuildInputs = [
-        autoPatchelfHook
-      ] ++ mattermostPluginDerivations;
-      buildInputs = [
-        cfg.package
-      ];
-      installPhase = ''
-        mkdir -p $out/data/plugins
-        plugins=(${escapeShellArgs (map (plugin: "${plugin}/share/plugin.tar.gz") mattermostPluginDerivations)})
-        for plugin in "''${plugins[@]}"; do
-          hash="$(sha256sum "$plugin" | cut -d' ' -f1)"
-          mkdir -p "$hash"
-          tar -C "$hash" -xzf "$plugin"
-          autoPatchelf "$hash"
-          GZIP_OPT=-9 tar -C "$hash" -cvzf "$out/data/plugins/$hash.tar.gz" .
-          rm -rf "$hash"
-        done
-      '';
-
-      dontUnpack = true;
-      dontPatch = true;
-      dontConfigure = true;
-      dontBuild = true;
-      preferLocalBuild = true;
-    };
-
-  mattermostConfWithoutPlugins = recursiveUpdate
-    { ServiceSettings.SiteURL = cfg.siteUrl;
-      ServiceSettings.ListenAddress = cfg.listenAddress;
+  mattermostConf = recursiveUpdate
+    {
+      ServiceSettings.SiteURL = cfg.siteUrl;
+      ServiceSettings.ListenAddress = "${cfg.listenAddress}:${toString cfg.port}";
       TeamSettings.SiteName = cfg.siteName;
       SqlSettings.DriverName = "postgres";
-      SqlSettings.DataSource = database;
-      PluginSettings.Directory = "${cfg.statePath}/plugins/server";
-      PluginSettings.ClientDirectory = "${cfg.statePath}/plugins/client";
+      SqlSettings.DataSource = "postgres:///${cfg.database.name}?host=/run/postgresql";
+      FileSettings.Directory = cfg.dataDir;
+      PluginSettings.Directory = "${cfg.dataDir}/plugins/server";
+      PluginSettings.ClientDirectory = "${cfg.dataDir}/plugins/client";
+      LogSettings.FileLocation = cfg.logDir;
     }
-    cfg.extraConfig;
-
-  mattermostConf = recursiveUpdate
-    mattermostConfWithoutPlugins
-    (
-      if mattermostPlugins == null then {}
-      else {
-        PluginSettings = {
-          Enable = true;
-        };
-      }
-    );
-
-  mattermostConfJSON = pkgs.writeText "mattermost-config.json" (builtins.toJSON mattermostConf);
+    cfg.settings;
 
+  mattermostConfJSON = (pkgs.formats.json { }).generate "mattermost-config.json" mattermostConf;
 in
-
 {
+  imports = [
+    (mkRemovedOptionModule [ "services" "mattermost" "plugins" ] "Plugin support has been removed as its fundamentally to get it working without patchelfing and patching Mattermost's Go code.")
+    (mkRemovedOptionModule [ "services" "mattermost" "matterircd" "enable" ] "This option has been removed as it shouldn't be part of the Mattermost module.")
+    (mkRemovedOptionModule [ "services" "mattermost" "matterircd" "package" ] "This option has been removed as it shouldn't be part of the Mattermost module.")
+    (mkRemovedOptionModule [ "services" "mattermost" "matterircd" "parameters" ] "This option has been removed as it shouldn't be part of the Mattermost module.")
+    (mkRemovedOptionModule [ "services" "mattermost" "localDatabaseCreate" ] "The PostgreSQL database now gets created automatically by default.")
+    (mkRemovedOptionModule [ "services" "mattermost" "localDatabasePassword" ] "The database is no longer secured via password but rather with UNIX user authentication.")
+    (mkRemovedOptionModule [ "services" "mattermost" "localDatabaseUser" ] "The database user now matches the user under which Mattermost runs under.")
+    (mkRenamedOptionModule [ "services" "mattermost" "localDatabaseName" ] [ "services" "mattermost" "database" "name" ])
+    (mkRenamedOptionModule [ "services" "mattermost" "extraConfig" ] [ "services" "mattermost" "settings" ])
+    (mkRenamedOptionModule [ "services" "mattermost" "statePath" ] [ "services" "mattermost" "dataDir" ])
+  ];
+
   options = {
     services.mattermost = {
       enable = mkEnableOption (lib.mdDoc "Mattermost chat server");
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.mattermost;
-        defaultText = "pkgs.mattermost";
-        description = lib.mdDoc "Mattermost derivation to use.";
+      package = mkPackageOption pkgs "mattermost" { };
+
+      user = mkOption {
+        type = types.str;
+        default = "mattermost";
+        description = lib.mdDoc "User account under which Mattermost runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "mattermost";
+        description = lib.mdDoc "Group under which Mattermost runs.";
       };
 
-      statePath = mkOption {
+      listenAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = lib.mdDoc "Address for Mattermost server to listens on.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8065;
+        description = lib.mdDoc "Port for Mattermost server to listens on.";
+      };
+
+      dataDir = mkOption {
         type = types.str;
         default = "/var/lib/mattermost";
         description = lib.mdDoc "Mattermost working directory";
       };
 
+      logDir = mkOption {
+        type = types.str;
+        default = "/var/log/mattermost";
+        description = lib.mdDoc "Mattermost logs directory";
+      };
+
+      configDir = mkOption {
+        type = types.str;
+        default = "/etc/mattermost";
+        description = lib.mdDoc "Mattermost config directory";
+      };
+
+      database = {
+        name = mkOption {
+          type = types.str;
+          default = "mattermost";
+          description = lib.mdDoc "Local Mattermost database name.";
+        };
+      };
+
       siteUrl = mkOption {
         type = types.str;
         example = "https://chat.example.com";
-        description = lib.mdDoc ''
-          URL this Mattermost instance is reachable under, without trailing slash.
-        '';
+        description = lib.mdDoc "URL the Mattermost instance is reachable under, without trailing slash.";
       };
 
       siteName = mkOption {
         type = types.str;
         default = "Mattermost";
-        description = lib.mdDoc "Name of this Mattermost site.";
-      };
-
-      listenAddress = mkOption {
-        type = types.str;
-        default = ":8065";
-        example = "[::1]:8065";
-        description = lib.mdDoc ''
-          Address and port this Mattermost instance listens to.
-        '';
+        description = lib.mdDoc "Name of the Mattermost site.";
       };
 
       mutableConfig = mkOption {
@@ -166,179 +131,103 @@ in
         '';
       };
 
-      extraConfig = mkOption {
+      settings = mkOption {
         type = types.attrs;
         default = { };
-        description = lib.mdDoc ''
-          Addtional configuration options as Nix attribute set in config.json schema.
-        '';
-      };
-
-      plugins = mkOption {
-        type = types.listOf (types.oneOf [types.path types.package]);
-        default = [];
-        example = "[ ./com.github.moussetc.mattermost.plugin.giphy-2.0.0.tar.gz ]";
-        description = lib.mdDoc ''
-          Plugins to add to the configuration. Overrides any installed if non-null.
-          This is a list of paths to .tar.gz files or derivations evaluating to
-          .tar.gz files.
-        '';
-      };
-
-      localDatabaseCreate = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          Create a local PostgreSQL database for Mattermost automatically.
-        '';
-      };
-
-      localDatabaseName = mkOption {
-        type = types.str;
-        default = "mattermost";
-        description = lib.mdDoc ''
-          Local Mattermost database name.
-        '';
-      };
-
-      localDatabaseUser = mkOption {
-        type = types.str;
-        default = "mattermost";
-        description = lib.mdDoc ''
-          Local Mattermost database username.
-        '';
-      };
-
-      localDatabasePassword = mkOption {
-        type = types.str;
-        default = "mmpgsecret";
-        description = lib.mdDoc ''
-          Password for local Mattermost database user.
-        '';
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "mattermost";
-        description = lib.mdDoc ''
-          User which runs the Mattermost service.
-        '';
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "mattermost";
-        description = lib.mdDoc ''
-          Group which runs the Mattermost service.
-        '';
-      };
-
-      matterircd = {
-        enable = mkEnableOption (lib.mdDoc "Mattermost IRC bridge");
-        package = mkOption {
-          type = types.package;
-          default = pkgs.matterircd;
-          defaultText = "pkgs.matterircd";
-          description = lib.mdDoc "matterircd derivation to use.";
-        };
-        parameters = mkOption {
-          type = types.listOf types.str;
-          default = [ ];
-          example = [ "-mmserver chat.example.com" "-bind [::]:6667" ];
-          description = lib.mdDoc ''
-            Set commandline parameters to pass to matterircd. See
-            https://github.com/42wim/matterircd#usage for more information.
-          '';
-        };
+        description = lib.mdDoc "Addtional configuration options as Nix attribute set in config.json schema.";
       };
     };
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable {
-      users.users = optionalAttrs (cfg.user == "mattermost") {
-        mattermost = {
-          group = cfg.group;
-          uid = config.ids.uids.mattermost;
-          home = cfg.statePath;
-        };
-      };
+  config = mkIf cfg.enable {
+    users.users.${cfg.user} = {
+      home = cfg.dataDir;
+      group = cfg.group;
+      isSystemUser = true;
+    };
 
-      users.groups = optionalAttrs (cfg.group == "mattermost") {
-        mattermost.gid = config.ids.gids.mattermost;
-      };
+    users.groups.${cfg.group} = { };
 
-      services.postgresql.enable = cfg.localDatabaseCreate;
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [{
+        name = cfg.user;
+        ensurePermissions."DATABASE ${cfg.database.name}" = "ALL PRIVILEGES";
+      }];
+    };
 
-      # The systemd service will fail to execute the preStart hook
-      # if the WorkingDirectory does not exist
-      system.activationScripts.mattermost = ''
-        mkdir -p "${cfg.statePath}"
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir} 0750 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.logDir} 0750 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.configDir} 0750 ${cfg.user} ${cfg.group} - -"
+      "d ${mattermostConf.PluginSettings.Directory} 0750 ${cfg.user} ${cfg.group} - -"
+      "d ${mattermostConf.PluginSettings.ClientDirectory} 0750 ${cfg.user} ${cfg.group} - -"
+      "L+ ${cfg.dataDir}/fonts - - - - ${cfg.package}/fonts"
+      "L+ ${cfg.dataDir}/i18n - - - - ${cfg.package}/i18n"
+      "L+ ${cfg.dataDir}/templates - - - - ${cfg.package}/templates"
+      "L+ ${cfg.dataDir}/client - - - - ${cfg.package}/client"
+    ];
+
+    systemd.services.mattermost = {
+      description = "Mattermost chat service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" "postgresql.service" ];
+      requires = [ "network.target" "postgresql.service" ];
+
+      preStart = lib.optionalString (!cfg.mutableConfig) ''
+        ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.configDir}/config.json"
+      '' + lib.optionalString cfg.mutableConfig ''
+        if ! test -e "${cfg.configDir}/.initial-created"; then
+          ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.configDir}/config.json"
+          touch "${cfg.configDir}/.initial-created"
+        fi
+      '' + lib.optionalString (cfg.mutableConfig && cfg.preferNixConfig) ''
+        echo "$(${pkgs.jq}/bin/jq -s '.[0] * .[1]' "${cfg.configDir}/config.json" ${mattermostConfJSON})" > "${cfg.configDir}/config.json"
       '';
 
-      systemd.services.mattermost = {
-        description = "Mattermost chat service";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" "postgresql.service" ];
-
-        preStart = ''
-          mkdir -p "${cfg.statePath}"/{data,config,logs,plugins}
-          mkdir -p "${cfg.statePath}/plugins"/{client,server}
-          ln -sf ${cfg.package}/{bin,fonts,i18n,templates,client} "${cfg.statePath}"
-        '' + lib.optionalString (mattermostPlugins != null) ''
-          rm -rf "${cfg.statePath}/data/plugins"
-          ln -sf ${mattermostPlugins}/data/plugins "${cfg.statePath}/data"
-        '' + lib.optionalString (!cfg.mutableConfig) ''
-          rm -f "${cfg.statePath}/config/config.json"
-          ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.statePath}/config/config.json"
-        '' + lib.optionalString cfg.mutableConfig ''
-          if ! test -e "${cfg.statePath}/config/.initial-created"; then
-            rm -f ${cfg.statePath}/config/config.json
-            ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.statePath}/config/config.json"
-            touch "${cfg.statePath}/config/.initial-created"
-          fi
-        '' + lib.optionalString (cfg.mutableConfig && cfg.preferNixConfig) ''
-          new_config="$(${pkgs.jq}/bin/jq -s '.[0] * .[1]' "${cfg.statePath}/config/config.json" ${mattermostConfJSON})"
-
-          rm -f "${cfg.statePath}/config/config.json"
-          echo "$new_config" > "${cfg.statePath}/config/config.json"
-        '' + lib.optionalString cfg.localDatabaseCreate (createDb {}) + ''
-          # Don't change permissions recursively on the data, current, and symlinked directories (see ln -sf command above).
-          # This dramatically decreases startup times for installations with a lot of files.
-          find . -maxdepth 1 -not -name data -not -name client -not -name templates -not -name i18n -not -name fonts -not -name bin -not -name . \
-            -exec chown "${cfg.user}:${cfg.group}" -R {} \; -exec chmod u+rw,g+r,o-rwx -R {} \;
+      serviceConfig = mkMerge [{
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/mattermost --config ${cfg.configDir}/config.json";
+        ReadWritePaths = [ cfg.dataDir cfg.logDir cfg.configDir ];
+        UMask = "0027";
+        Restart = "always";
+        RestartSec = 10;
+        LimitNOFILE = 49152;
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+      }
+        (mkIf (cfg.dataDir == "/var/lib/mattermost") {
+          StateDirectory = baseNameOf cfg.dataDir;
+          StateDirectoryMode = "0750";
+        })
+        (mkIf (cfg.logDir == "/var/log/mattermost") {
+          LogsDirectory = baseNameOf cfg.logDir;
+          LogsDirectoryMode = "0750";
+        })
+        (mkIf (cfg.configDir == "/etc/mattermost") {
+          ConfigurationDirectory = baseNameOf cfg.configDir;
+          ConfigurationDirectoryMode = "0750";
+        })];
+    };
 
-          chown "${cfg.user}:${cfg.group}" "${cfg.statePath}/data" .
-          chmod u+rw,g+r,o-rwx "${cfg.statePath}/data" .
-        '';
+    assertions = [{ assertion = !(lib.hasInfix ":" cfg.listenAddress); message = "listenAddress should not include a port, use services.mattermost.port to specify the port."; }];
+  };
 
-        serviceConfig = {
-          PermissionsStartOnly = true;
-          User = cfg.user;
-          Group = cfg.group;
-          ExecStart = "${cfg.package}/bin/mattermost";
-          WorkingDirectory = "${cfg.statePath}";
-          Restart = "always";
-          RestartSec = "10";
-          LimitNOFILE = "49152";
-        };
-        unitConfig.JoinsNamespaceOf = mkIf cfg.localDatabaseCreate "postgresql.service";
-      };
-    })
-    (mkIf cfg.matterircd.enable {
-      systemd.services.matterircd = {
-        description = "Mattermost IRC bridge service";
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          User = "nobody";
-          Group = "nogroup";
-          ExecStart = "${cfg.matterircd.package}/bin/matterircd ${escapeShellArgs cfg.matterircd.parameters}";
-          WorkingDirectory = "/tmp";
-          PrivateTmp = true;
-          Restart = "always";
-          RestartSec = "5";
-        };
-      };
-    })
-  ];
+  meta.maintainers = with lib.maintainers; [ kranzes ];
 }
diff --git a/nixos/tests/mattermost.nix b/nixos/tests/mattermost.nix
index 49b418d9fff7..b0feeb8e592a 100644
--- a/nixos/tests/mattermost.nix
+++ b/nixos/tests/mattermost.nix
@@ -1,124 +1,117 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }:
-let
-  host = "smoke.test";
-  port = "8065";
-  url = "http://${host}:${port}";
-  siteName = "NixOS Smoke Tests, Inc.";
-
-  makeMattermost = mattermostConfig:
-    { config, ... }: {
-      environment.systemPackages = [
-        pkgs.mattermost
-        pkgs.curl
-        pkgs.jq
-      ];
-      networking.hosts = {
-        "127.0.0.1" = [ host ];
-      };
-      services.mattermost = lib.recursiveUpdate {
-        enable = true;
-        inherit siteName;
-        listenAddress = "0.0.0.0:${port}";
-        siteUrl = url;
-        extraConfig = {
-          SupportSettings.AboutLink = "https://nixos.org";
-        };
-      } mattermostConfig;
-    };
-in
-{
-  name = "mattermost";
-
-  nodes = {
-    mutable = makeMattermost {
-      mutableConfig = true;
-      extraConfig.SupportSettings.HelpLink = "https://search.nixos.org";
-    };
-    mostlyMutable = makeMattermost {
-      mutableConfig = true;
-      preferNixConfig = true;
-      plugins = let
-        mattermostDemoPlugin = pkgs.fetchurl {
-          url = "https://github.com/mattermost/mattermost-plugin-demo/releases/download/v0.9.0/com.mattermost.demo-plugin-0.9.0.tar.gz";
-          sha256 = "1h4qi34gcxcx63z8wiqcf2aaywmvv8lys5g8gvsk13kkqhlmag25";
+  let
+    host = "smoke.test";
+    port = 8065;
+    url = "http://${host}:${toString port}";
+    siteName = "NixOS Smoke Tests, Inc.";
+
+    makeMattermost = mattermostConfig:
+      { config, ... }: {
+        environment.systemPackages = [
+          pkgs.mattermost
+          pkgs.curl
+          pkgs.jq
+        ];
+        networking.hosts = {
+          "127.0.0.1" = [ host ];
         };
-      in [
-        mattermostDemoPlugin
-      ];
-    };
-    immutable = makeMattermost {
-      mutableConfig = false;
-      extraConfig.SupportSettings.HelpLink = "https://search.nixos.org";
-    };
-  };
-
-  testScript = let
-    expectConfig = jqExpression: pkgs.writeShellScript "expect-config" ''
-      set -euo pipefail
-      echo "Expecting config to match: "${lib.escapeShellArg jqExpression} >&2
-      curl ${lib.escapeShellArg url} >/dev/null
-      config="$(curl ${lib.escapeShellArg "${url}/api/v4/config/client?format=old"})"
-      echo "Config: $(echo "$config" | ${pkgs.jq}/bin/jq)" >&2
-      [[ "$(echo "$config" | ${pkgs.jq}/bin/jq -r ${lib.escapeShellArg ".SiteName == $siteName and .Version == ($mattermostName / $sep)[-1] and (${jqExpression})"} --arg siteName ${lib.escapeShellArg siteName} --arg mattermostName ${lib.escapeShellArg pkgs.mattermost.name} --arg sep '-')" = "true" ]]
-    '';
-
-    setConfig = jqExpression: pkgs.writeShellScript "set-config" ''
-      set -euo pipefail
-      mattermostConfig=/var/lib/mattermost/config/config.json
-      newConfig="$(${pkgs.jq}/bin/jq -r ${lib.escapeShellArg jqExpression} $mattermostConfig)"
-      rm -f $mattermostConfig
-      echo "$newConfig" > "$mattermostConfig"
-    '';
+        services.mattermost = lib.recursiveUpdate
+          {
+            enable = true;
+            inherit siteName;
+            listenAddress = "0.0.0.0";
+            inherit port;
+            siteUrl = url;
+            settings.SupportSettings.AboutLink = "https://nixos.org";
+          }
+          mattermostConfig;
+      };
   in
-  ''
-    start_all()
-
-    ## Mutable node tests ##
-    mutable.wait_for_unit("mattermost.service")
-    mutable.wait_for_open_port(8065)
-
-    # Get the initial config
-    mutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
-
-    # Edit the config
-    mutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
-    mutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
-    mutable.systemctl("restart mattermost.service")
-    mutable.wait_for_open_port(8065)
-
-    # AboutLink and HelpLink should be changed
-    mutable.succeed("${expectConfig ''.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"''}")
-
-    ## Mostly mutable node tests ##
-    mostlyMutable.wait_for_unit("mattermost.service")
-    mostlyMutable.wait_for_open_port(8065)
-
-    # Get the initial config
-    mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org"''}")
-
-    # Edit the config
-    mostlyMutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
-    mostlyMutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
-    mostlyMutable.systemctl("restart mattermost.service")
-    mostlyMutable.wait_for_open_port(8065)
-
-    # AboutLink should be overridden by NixOS configuration; HelpLink should be what we set above
-    mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"''}")
-
-    ## Immutable node tests ##
-    immutable.wait_for_unit("mattermost.service")
-    immutable.wait_for_open_port(8065)
-
-    # Get the initial config
-    immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
-
-    # Edit the config
-    immutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
-    immutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
-    immutable.systemctl("restart mattermost.service")
-    immutable.wait_for_open_port(8065)
-
-    # Our edits should be ignored on restart
-    immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
-  '';
-})
+  {
+    name = "mattermost";
+
+    nodes = {
+      mutable = makeMattermost {
+        mutableConfig = true;
+        settings.SupportSettings.HelpLink = "https://search.nixos.org";
+      };
+      mostlyMutable = makeMattermost {
+        mutableConfig = true;
+        preferNixConfig = true;
+      };
+      immutable = makeMattermost {
+        mutableConfig = false;
+        settings.SupportSettings.HelpLink = "https://search.nixos.org";
+      };
+    };
+
+    testScript =
+      let
+        expectConfig = jqExpression: pkgs.writeShellScript "expect-config" ''
+          set -euo pipefail
+          echo "Expecting config to match: "${lib.escapeShellArg jqExpression} >&2
+          curl ${lib.escapeShellArg url} >/dev/null
+          config="$(curl ${lib.escapeShellArg "${url}/api/v4/config/client?format=old"})"
+          echo "Config: $(echo "$config" | ${pkgs.jq}/bin/jq)" >&2
+          [[ "$(echo "$config" | ${pkgs.jq}/bin/jq -r ${lib.escapeShellArg ".SiteName == $siteName and .Version == ($mattermostName / $sep)[-1] and (${jqExpression})"} --arg siteName ${lib.escapeShellArg siteName} --arg mattermostName ${lib.escapeShellArg pkgs.mattermost.name} --arg sep '-')" = "true" ]]
+        '';
+
+        setConfig = jqExpression: pkgs.writeShellScript "set-config" ''
+          set -euo pipefail
+          mattermostConfig=/etc/mattermost/config.json
+          newConfig="$(${pkgs.jq}/bin/jq -r ${lib.escapeShellArg jqExpression} $mattermostConfig)"
+          sudo -u mattermost echo "$newConfig" > "$mattermostConfig"
+        '';
+      in
+      ''
+        start_all()
+
+        ## Mutable node tests ##
+        mutable.wait_for_unit("mattermost.service")
+        mutable.wait_for_open_port(8065)
+
+        # Get the initial config
+        mutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+
+        # Edit the config
+        mutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
+        mutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
+        mutable.systemctl("restart mattermost.service")
+        mutable.wait_for_open_port(8065)
+
+        # AboutLink and HelpLink should be changed
+        mutable.succeed("${expectConfig ''.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"''}")
+
+        ## Mostly mutable node tests ##
+        mostlyMutable.wait_for_unit("mattermost.service")
+        mostlyMutable.wait_for_open_port(8065)
+
+        # Get the initial config
+        mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org"''}")
+
+        # Edit the config
+        mostlyMutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
+        mostlyMutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
+        mostlyMutable.systemctl("restart mattermost.service")
+        mostlyMutable.wait_for_open_port(8065)
+
+        # AboutLink should be overridden by NixOS configuration; HelpLink should be what we set above
+        mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"''}")
+
+        ## Immutable node tests ##
+        immutable.wait_for_unit("mattermost.service")
+        immutable.wait_for_open_port(8065)
+
+        # Get the initial config
+        immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+
+        # Edit the config
+        immutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
+        immutable.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
+        immutable.systemctl("restart mattermost.service")
+        immutable.wait_for_open_port(8065)
+
+        # Our edits should be ignored on restart
+        immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+      '';
+  })
diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index e71cd6a84bb4..8968526d0725 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -39,7 +39,7 @@ buildGoModule rec {
     find $out/{client,i18n,fonts,templates,config} -type f -exec chmod -x {} \;
   '';
 
-  passthru.tests.mattermost = nixosTests.mattermost;
+  passthru.test = nixosTests.mattermost;
 
   meta = with lib; {
     description = "Mattermost is an open source platform for secure collaboration across the entire software development lifecycle";
