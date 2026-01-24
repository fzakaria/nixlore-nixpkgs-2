From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lavalink: refactor
Date: Sat, 24 Jan 2026 21:13:04 +0000
Message-ID: <483466.patch.21fb6c4fdabf@nixpkgs.nixlore.dev>
In-Reply-To: <483466@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466/commits/21fb6c4fdabf7dfceae254a9a1d2292588e2edeb
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Improved settings and plugins to be more nix idiomatic
- Removed 'password' in favor of 'passwordFile'
- Update associated tests to match the module update
- Hardened the lavalink service
- Added a release note describing the changes
- Add missing maintainer in the NixOS module
---
 doc/release-notes/rl-2611.section.md      |  32 ++
 nixos/modules/services/audio/lavalink.nix | 573 ++++++++++++++--------
 nixos/tests/lavalink.nix                  | 117 ++++-
 3 files changed, 502 insertions(+), 220 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..b708ed9af6f2 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -86,6 +86,8 @@
   An existing but unreadable or invalid system bundle does not trigger the fallback.
   Explicit `NIX_SSL_CERT_FILE` and `SSL_CERT_FILE` overrides still take precedence.
 
+- The option {option}`services.lavalink.password` has been removed in favor of an out of store file in {option}`services.lavalink.passwordFile`.
+
 - `hyperfine` has been updated from 1.21.0 to 2.0.0, which contains several breaking changes:
   - Benchmarked commands are now executed directly instead of through an intermediate shell. Pass `-S`/`--shell=default` to restore the previous behavior.
   - The `--export-json` format has changed (schema version 2); tools consuming the exported JSON must be updated.
@@ -525,6 +527,36 @@
 
 - `whisparr` is now an alias for `whisparr_2`, and `whisparr_3` is now available.
 
+- The option {option}`services.lavalink.plugins` has changed significantly. Instead of being a list of plugin settings and their fetchers in one set, it
+  is now attributes of a plugin fetcher and an additional option {option}`services.lavalink.plugins.<name>.settings` defining the plugin's settings.
+
+  If you had the youtube plugin installed, your configuration probably looks similar to the following:
+  ```nix
+  {
+    services.lavalink.plugins = [
+      {
+        dependency = "dev.lavalink.youtube:youtube-plugin:1.16.0";
+        hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+        configName = "youtube";
+        extraConfig.enabled = true;
+      }
+    ];
+  }
+  ```
+
+  This is what the migration could look like:
+  ```nix
+  {
+    services.lavalink.plugins.youtube = {
+      dependency = "dev.lavalink.youtube:youtube-plugin:1.16.0";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+      settings.enabled = true;
+    };
+  }
+  ```
+
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
 - `nextpnr` introduced support for the nexus and gatemate architectures. Building support for each individual architecture can be configured using the package parameters.
diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
index ce1fad7755bb..62807370c40d 100644
--- a/nixos/modules/services/audio/lavalink.nix
+++ b/nixos/modules/services/audio/lavalink.nix
@@ -11,45 +11,187 @@ let
     mkEnableOption
     mkIf
     types
+    literalExpression
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    attrValues
+    pipe
+    filterAttrs
+    mapAttrs
+    optionalString
+    optionals
     ;
 
   cfg = config.services.lavalink;
 
   format = pkgs.formats.yaml { };
-in
-
-{
-  options.services.lavalink = {
-    enable = mkEnableOption "Lavalink";
-
-    package = lib.mkPackageOption pkgs "lavalink" { };
 
-    password = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "s3cRe!p4SsW0rD";
+  hasPlugins = cfg.plugins != { };
+  isDeprecatedPlugin = (builtins.typeOf cfg.plugins) == "list";
+  pluginModule.options = {
+    dependency = mkOption {
+      type = types.str;
+      example = "dev.lavalink.youtube:youtube-plugin:1.8.0";
       description = ''
-        The password for Lavalink's authentication in plain text.
+        The coordinates of the plugin.
       '';
     };
 
-    port = mkOption {
-      type = types.port;
-      default = 2333;
-      example = 4567;
+    repository = mkOption {
+      type = types.str;
+      default = "https://maven.lavalink.dev/releases";
+      example = "https://maven.example.com/releases";
       description = ''
-        The port that Lavalink will use.
+        The plugin repository. Defaults to the lavalink releases repository.
+
+        To use the snapshots repository, use <https://maven.lavalink.dev/snapshots> instead.
       '';
     };
 
-    address = mkOption {
+    hash = mkOption {
       type = types.str;
-      default = "0.0.0.0";
-      example = "127.0.0.1";
+      default = "";
+      example = lib.fakeHash;
+      description = ''
+        The hash of the plugin's jar file
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule { freeformType = format.type; };
+      default = { };
+      example = literalExpression ''
+        {
+          # Settings part of the youtube plugin
+          enabled = true;
+          allowSearch = true;
+          allowDirectVideoIds = true;
+          allowDirectPlaylistIds = true;
+        }
+      '';
       description = ''
-        The network address to bind to.
+        The settings for the plugin.
       '';
     };
+  };
+
+  fetchPlugin =
+    plugin:
+    let
+      pluginParts = lib.match ''^(.*?:(.*?):)([0-9]+\.[0-9]+\.[0-9]+)$'' plugin.dependency;
+
+      pluginWebPath = lib.replaceStrings [ "." ":" ] [ "/" "/" ] (lib.elemAt pluginParts 0);
+
+      pluginFileName = lib.elemAt pluginParts 1;
+      pluginVersion = lib.elemAt pluginParts 2;
+
+      pluginFile = "${pluginFileName}-${pluginVersion}.jar";
+      pluginUrl = "${plugin.repository}/${pluginWebPath}${pluginVersion}/${pluginFile}";
+    in
+    pkgs.fetchurl {
+      url = pluginUrl;
+      inherit (plugin) hash;
+    };
+
+  pluginFarm = pipe cfg.plugins [
+    attrValues
+    (map fetchPlugin)
+    (pkgs.linkFarmFromDrvs "lavalink-plugins")
+  ];
+
+  configWithPlugins = lib.attrsets.recursiveUpdate cfg.settings {
+    plugins = pipe cfg.plugins [
+      (filterAttrs (_: plugin: plugin.settings != { }))
+      (mapAttrs (_: plugin: plugin.settings))
+    ];
+
+    lavalink.pluginsDir = pluginFarm;
+    lavalink.plugins = pipe cfg.plugins [
+      attrValues
+      (map (
+        pluginConfig:
+        removeAttrs pluginConfig [
+          "configName"
+          "extraConfig"
+          "settings"
+          "hash"
+        ]
+      ))
+    ];
+  };
+
+  configFile = format.generate "application.yml" (
+    if hasPlugins then configWithPlugins else cfg.settings
+  );
+in
+
+{
+  imports = [
+    (mkRemovedOptionModule
+      [
+        "services"
+        "lavalink"
+        "password"
+      ]
+      ''
+        The {option}`services.lavalink.password` option was removed,
+        because it's insecure to store passwords in the nix store.
+
+        Define a path to a file, outside the nix store, containing the
+        password in {option}`services.lavalink.passwordFile` instead.
+
+        See the [NixOS release notes] for more information.
+
+        [NixOS release notes]: https://nixos.org/manual/nixos/unstable/release-notes#sec-release-26.11-incompatibilities
+      ''
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "lavalink"
+        "extraConfig"
+      ]
+      [
+        "services"
+        "lavalink"
+        "settings"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "lavalink"
+        "enableHttp2"
+      ]
+      [
+        "services"
+        "lavalink"
+        "settings"
+        "server"
+        "http2"
+        "enabled"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "lavalink"
+        "port"
+      ]
+      [
+        "services"
+        "lavalink"
+        "settings"
+        "server"
+        "port"
+      ]
+    )
+  ];
+
+  options.services.lavalink = {
+    enable = mkEnableOption "Lavalink";
+
+    package = lib.mkPackageOption pkgs "lavalink" { };
 
     openFirewall = mkOption {
       type = types.bool;
@@ -63,7 +205,7 @@ in
     user = mkOption {
       type = types.str;
       default = "lavalink";
-      example = "root";
+      example = "media";
       description = ''
         The user of the service.
       '';
@@ -72,7 +214,7 @@ in
     group = mkOption {
       type = types.str;
       default = "lavalink";
-      example = "medias";
+      example = "media";
       description = ''
         The group of the service.
       '';
@@ -81,111 +223,168 @@ in
     home = mkOption {
       type = types.str;
       default = "/var/lib/lavalink";
-      example = "/home/lavalink";
+      example = "/srv/lavalink";
       description = ''
-        The home directory for lavalink.
+        The home directory containing lavalink's state files,
+        {file}`application.yml` configuration, and plugins.
       '';
     };
 
-    enableHttp2 = mkEnableOption "HTTP/2 support";
-
     jvmArgs = mkOption {
       type = types.str;
-      default = "-Xmx4G";
+      default = "";
       example = "-Djava.io.tmpdir=/var/lib/lavalink/tmp -Xmx6G";
       description = ''
         Set custom JVM arguments.
       '';
     };
 
+    passwordFile = mkOption {
+      type = types.nullOr types.externalPath;
+      default = null;
+      example = "/run/secrets/lavalinkPassword";
+      description = ''
+        A file containing the password for authentication with lavalink.
+      '';
+    };
+
     environmentFile = mkOption {
       type = types.nullOr types.str;
       default = null;
       example = "/run/secrets/lavalink/passwordEnvFile";
       description = ''
         Add custom environment variables from a file.
-        See <https://lavalink.dev/configuration/index.html#example-environment-variables> for the full documentation.
+
+        See <https://lavalink.dev/configuration/index.html#example-environment-variables>
+        for the full documentation.
       '';
     };
 
     plugins = mkOption {
-      type = types.listOf (
-        types.submodule {
-          options = {
-            dependency = mkOption {
-              type = types.str;
-              example = "dev.lavalink.youtube:youtube-plugin:1.8.0";
-              description = ''
-                The coordinates of the plugin.
-              '';
-            };
-
-            repository = mkOption {
-              type = types.str;
-              example = "https://maven.example.com/releases";
-              default = "https://maven.lavalink.dev/releases";
-              description = ''
-                The plugin repository. Defaults to the lavalink releases repository.
-
-                To use the snapshots repository, use <https://maven.lavalink.dev/snapshots> instead
-              '';
-            };
-
-            hash = mkOption {
-              type = types.str;
-              example = lib.fakeHash;
-              description = ''
-                The hash of the plugin.
-              '';
-            };
-
-            configName = mkOption {
-              type = types.nullOr types.str;
-              example = "youtube";
-              default = null;
-              description = ''
-                The name of the plugin to use as the key for the plugin configuration.
-              '';
+      type =
+        types.either
+          # Pre 26.11 definition
+          (types.listOf (
+            types.submodule {
+              options = (removeAttrs pluginModule.options [ "settings" ]) // {
+                configName = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  description = ''
+                    The configuration key of the plugin in the server's
+                    {file}`application.yml` under `plugins`.
+
+                    This option is deprecated. Please migrate to the
+                    attribute set definition instead.
+
+                    See the [NixOS release notes] for more information.
+
+                    [NixOS release notes]: https://nixos.org/manual/nixos/unstable/release-notes#sec-release-26.05-incompatibilities
+                  '';
+                };
+
+                extraConfig = pluginModule.options.settings // {
+                  description = pluginModule.options.settings.description + ''
+                    This option is deprecated. Please migrate to the
+                    attribute set definition instead.
+
+                    See the [NixOS release notes] for more information.
+
+                    [NixOS release notes]: https://nixos.org/manual/nixos/unstable/release-notes#sec-release-26.05-incompatibilities
+                  '';
+                };
+              };
+            }
+          ))
+          (types.attrsOf (types.submodule pluginModule));
+
+      # Migrate lists
+      apply =
+        config:
+
+        if (lib.typeOf config) != "list" then
+          config
+        else
+          let
+            updatePlugin = plugin: {
+              name = if plugin.configName != null then plugin.configName else plugin.dependency;
+              value = (removeAttrs plugin [ "extraConfig" ]) // {
+                settings = plugin.extraConfig;
+              };
             };
+          in
+          pipe config [
+            (map updatePlugin)
+            builtins.listToAttrs
+          ];
 
-            extraConfig = mkOption {
-              type = types.submodule { freeformType = format.type; };
-              default = { };
-              description = ''
-                The configuration for the plugin.
-
-                The {option}`services.lavalink.plugins.*.configName` option must be set.
-              '';
-            };
-          };
-        }
-      );
-      default = [ ];
+      default = { };
 
-      example = lib.literalExpression ''
-        [
-          {
+      example = literalExpression ''
+        {
+          youtube = {
+            # Fetcher arguments
             dependency = "dev.lavalink.youtube:youtube-plugin:1.8.0";
             repository = "https://maven.lavalink.dev/snapshots";
             hash = lib.fakeHash;
-            configName = "youtube";
-            extraConfig = {
+
+            # Add an object called "youtube" with the following settings at the root of the application.yaml
+            settings = {
               enabled = true;
               allowSearch = true;
               allowDirectVideoIds = true;
               allowDirectPlaylistIds = true;
             };
           }
-        ]
+
+          lavasrc = {
+            dependency = "com.github.topi314.lavasrc:lavasrc-plugin:4.8.1";
+            hash = lib.fakeHash;
+
+            settings = {
+              providers = [ "ytsearch:%QUERY%" ];
+              lyrics-sources.youtube = true;
+            };
+          }
+        }
       '';
 
       description = ''
-        A list of plugins for lavalink.
+        Plugins mapped to fetcher arguments and their settings.
+
+        Make sure to set the same attribute name as the key used
+        for configuration under `plugins`. Usually, if the plugin
+        provides server settings, those are found in the
+        {file}`README.md` of the project's repository.
       '';
     };
 
-    extraConfig = mkOption {
-      type = types.submodule { freeformType = format.type; };
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = format.type;
+
+        options.server = {
+          address = mkOption {
+            type = types.str;
+            default = "0.0.0.0";
+            example = "127.0.0.1";
+            description = ''
+              The network address to bind to.
+            '';
+          };
+
+          port = mkOption {
+            type = types.port;
+            default = 2333;
+            example = 4567;
+            description = ''
+              The port that lavalink binds to.
+            '';
+          };
+
+          http2.enabled = mkEnableOption "HTTP/2 support";
+        };
+      };
 
       description = ''
         Configuration to write to {file}`application.yml`.
@@ -197,7 +396,7 @@ in
 
       default = { };
 
-      example = lib.literalExpression ''
+      example = literalExpression ''
         {
           lavalink.server = {
             sources.twitch = true;
@@ -211,125 +410,103 @@ in
     };
   };
 
-  config =
-    let
-      pluginSymlinks = lib.concatStringsSep "\n" (
-        map (
-          pluginCfg:
-          let
-            pluginParts = lib.match ''^(.*?:(.*?):)([0-9]+\.[0-9]+\.[0-9]+)$'' pluginCfg.dependency;
-
-            pluginWebPath = lib.replaceStrings [ "." ":" ] [ "/" "/" ] (lib.elemAt pluginParts 0);
-
-            pluginFileName = lib.elemAt pluginParts 1;
-            pluginVersion = lib.elemAt pluginParts 2;
-
-            pluginFile = "${pluginFileName}-${pluginVersion}.jar";
-            pluginUrl = "${pluginCfg.repository}/${pluginWebPath}${pluginVersion}/${pluginFile}";
-
-            plugin = pkgs.fetchurl {
-              url = pluginUrl;
-              inherit (pluginCfg) hash;
-            };
-          in
-          "ln -sf ${plugin} ${cfg.home}/plugins/${pluginFile}"
-        ) cfg.plugins
-      );
-
-      pluginExtraConfigs = builtins.listToAttrs (
-        map (pluginConfig: lib.attrsets.nameValuePair pluginConfig.configName pluginConfig.extraConfig) (
-          lib.lists.filter (pluginCfg: pluginCfg.configName != null) cfg.plugins
-        )
-      );
-
-      config = lib.attrsets.recursiveUpdate cfg.extraConfig {
-        server = {
-          inherit (cfg) port address;
-          http2.enabled = cfg.enableHttp2;
-        };
-
-        plugins = pluginExtraConfigs;
-        lavalink.plugins = (
-          map (
-            pluginConfig:
-            removeAttrs pluginConfig [
-              "name"
-              "extraConfig"
-              "hash"
-            ]
-          ) cfg.plugins
-        );
-      };
-
-      configWithPassword = lib.attrsets.recursiveUpdate config (
-        lib.attrsets.optionalAttrs (cfg.password != null) { lavalink.server.password = cfg.password; }
-      );
-
-      configFile = format.generate "application.yml" configWithPassword;
-    in
-    mkIf cfg.enable {
-      assertions = [
-        {
-          assertion =
-            !(lib.lists.any (
-              pluginCfg: pluginCfg.extraConfig != { } && pluginCfg.configName == null
-            ) cfg.plugins);
-          message = "Plugins with extra configuration need to have the `configName` attribute defined";
-        }
-      ];
-
-      networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
-
-      users.groups = mkIf (cfg.group == "lavalink") { lavalink = { }; };
-      users.users = mkIf (cfg.user == "lavalink") {
-        lavalink = {
-          inherit (cfg) home;
-          group = "lavalink";
-          description = "The user for the Lavalink server";
-          isSystemUser = true;
-        };
+  config = mkIf cfg.enable {
+    assertions = optionals isDeprecatedPlugin [
+      {
+        assertion = lib.lists.all (
+          pluginCfg: pluginCfg.extraConfig == { } || pluginCfg.configName != null
+        ) cfg.plugins;
+        message = "Plugins with {option}`extraConfig` defined require the option {option}`configName`";
+      }
+    ];
+
+    warnings = optionals isDeprecatedPlugin [
+      ''
+        Defining a list of plugins has been deprecated in favor of an attribute set.
+        See the [NixOS release notes] for more information.
+
+        [NixOS release notes]: https://nixos.org/manual/nixos/unstable/release-notes#sec-release-26.05-incompatibilities
+      ''
+    ];
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
+    users.groups = mkIf (cfg.group == "lavalink") { lavalink = { }; };
+    users.users = mkIf (cfg.user == "lavalink") {
+      lavalink = {
+        isSystemUser = true;
+        description = "The user for the Lavalink server";
+        group = "lavalink";
+        inherit (cfg) home;
       };
+    };
 
-      systemd.tmpfiles.settings."10-lavalink" =
-        let
-          dirConfig = {
-            inherit (cfg) user group;
-            mode = "0700";
-          };
-        in
-        {
-          "${cfg.home}/plugins".d = mkIf (cfg.plugins != [ ]) dirConfig;
-          ${cfg.home}.d = dirConfig;
-        };
+    systemd.tmpfiles.settings."10-lavalink"."${cfg.home}/application.yml"."L+".argument =
+      configFile.outPath;
 
-      systemd.services.lavalink = {
-        description = "Lavalink Service";
+    systemd.services.lavalink = {
+      description = "Lavalink Service";
 
-        wantedBy = [ "multi-user.target" ];
-        after = [
-          "syslog.target"
-          "network.target"
-        ];
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "syslog.target"
+        "network.target"
+      ];
 
-        script = ''
-          ${pluginSymlinks}
+      environment = mkIf (cfg.jvmArgs != "") { JAVA_TOOL_OPTIONS = cfg.jvmArgs; };
 
-          ln -sf ${configFile} ${cfg.home}/application.yml
-          export _JAVA_OPTIONS="${cfg.jvmArgs}"
+      script = ''
+        ${optionalString (cfg.passwordFile != null) ''
+          export LAVALINK_SERVER_PASSWORD="$(cat "$CREDENTIALS_DIRECTORY/LAVALINK_SERVER_PASSWORD")"
+        ''}
+        ${lib.getExe cfg.package}
+      '';
 
-          ${lib.getExe cfg.package}
-        '';
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
 
-        serviceConfig = {
-          User = cfg.user;
-          Group = cfg.group;
+        Type = "simple";
+        Restart = "on-failure";
 
-          Type = "simple";
-          Restart = "on-failure";
+        EnvironmentFile = optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
+        LoadCredential = mkIf (cfg.passwordFile != null) [ "LAVALINK_SERVER_PASSWORD:${cfg.passwordFile}" ];
+        StateDirectory = mkIf (cfg.home == "/var/lib/lavalink") "lavalink";
+        WorkingDirectory = "~";
 
-          EnvironmentFile = cfg.environmentFile;
-          WorkingDirectory = cfg.home;
-        };
+        # Hardening
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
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
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+        ];
+        UMask = "0027";
       };
+
+      restartTriggers = [ configFile ];
     };
+  };
+
+  meta.maintainers = with lib.maintainers; [ nanoyaki ];
 }
diff --git a/nixos/tests/lavalink.nix b/nixos/tests/lavalink.nix
index 878f05094190..f3dac21059ea 100644
--- a/nixos/tests/lavalink.nix
+++ b/nixos/tests/lavalink.nix
@@ -2,6 +2,49 @@
 
 let
   password = "s3cRe!p4SsW0rD";
+
+  common =
+    { pkgs, ... }:
+
+    {
+      services.lavalink = {
+        enable = true;
+        passwordFile = "/etc/lavalink-password";
+
+        settings = {
+          # Disable deprecated youtube source
+          lavalink.server.sources.youtube = false;
+          # Disable twitch web requests
+          lavalink.server.sources.twitch = false;
+        };
+      };
+
+      environment.etc."lavalink-password".text = password;
+
+      # Imitate the actual repository
+      # so that the plugin update check doesn't
+      # crash the program
+      services.httpd = {
+        enable = true;
+        virtualHosts."maven.lavalink.dev".locations."/releases/dev/lavalink/youtube/youtube-plugin/maven-metadata.xml".alias =
+          pkgs.writeText "maven-metadata.xml" ''
+            <metadata>
+              <groupId>dev.lavalink.youtube</groupId>
+              <artifactId>youtube-plugin</artifactId>
+              <versioning>
+                <latest>1.16.0</latest>
+                <release>1.16.0</release>
+                <versions>
+                  <version>1.16.0</version>
+                </versions>
+                <lastUpdated>20251103203930</lastUpdated>
+              </versioning>
+            </metadata>
+          '';
+      };
+
+      networking.hosts."127.0.0.1" = [ "maven.lavalink.dev" ];
+    };
 in
 
 {
@@ -9,35 +52,65 @@ in
   meta.maintainers = with lib.maintainers; [ nanoyaki ];
 
   nodes = {
-    machine = {
-      services.lavalink = {
-        enable = true;
-        port = 1234;
-        inherit password;
-      };
-    };
-    machine2 =
-      { pkgs, ... }:
+    default_2605.imports = [
+      common
+
       {
-        services.lavalink = {
-          enable = true;
-          port = 1235;
-          environmentFile = "${pkgs.writeText "passwordEnvFile" ''
-            LAVALINK_SERVER_PASSWORD=${password}
-          ''}";
+        services.lavalink.settings.server.port = 1234;
+        services.lavalink.plugins.youtube = {
+          # Use http for the test; the fetcher
+          # will redirect automatically anyway
+          repository = "http://maven.lavalink.dev/releases";
+          dependency = "dev.lavalink.youtube:youtube-plugin:1.16.0";
+          hash = "sha256-wKD+C7Y3nj+MpQDIRWvSIJ678jnRxzxEW0e0JkoszA4=";
+
+          settings.enabled = true;
         };
-      };
+      }
+    ];
+
+    deprecated.imports = [
+      common
+
+      {
+        services.lavalink.settings.server.port = 1235;
+        services.lavalink.plugins = [
+          {
+            # Use http for the test; the fetcher
+            # will redirect automatically anyway
+            repository = "http://maven.lavalink.dev/releases";
+            dependency = "dev.lavalink.youtube:youtube-plugin:1.16.0";
+            hash = "sha256-wKD+C7Y3nj+MpQDIRWvSIJ678jnRxzxEW0e0JkoszA4=";
+
+            configName = "youtube";
+            extraConfig.enabled = true;
+          }
+        ];
+      }
+    ];
   };
 
   testScript = ''
     start_all()
 
-    machine.wait_for_unit("lavalink.service")
-    machine.wait_for_open_port(1234)
-    machine.succeed("curl --header \"User-Id: 1204475253028429844\" --header \"Client-Name: shoukaku/4.1.1\" --header \"Authorization: ${password}\" http://localhost:1234/v4/info --fail -v")
+    default_2605.wait_for_unit('lavalink.service')
+    default_2605.wait_for_open_port(1234)
+    default_2605.succeed(
+      'curl --fail -v '
+      + '--header "User-Id: 1204475253028429844" '
+      + '--header "Client-Name: shoukaku/4.1.1" '
+      + '--header "Authorization: ${password}" '
+      + 'http://localhost:1234/v4/info'
+    )
 
-    machine2.wait_for_unit("lavalink.service")
-    machine2.wait_for_open_port(1235)
-    machine2.succeed("curl --header \"User-Id: 1204475253028429844\" --header \"Client-Name: shoukaku/4.1.1\" --header \"Authorization: ${password}\" http://localhost:1235/v4/info --fail -v")
+    deprecated.wait_for_unit('lavalink.service')
+    deprecated.wait_for_open_port(1235)
+    deprecated.succeed(
+      'curl --fail -v '
+      + '--header "User-Id: 1204475253028429844" '
+      + '--header "Client-Name: shoukaku/4.1.1" '
+      + '--header "Authorization: ${password}" '
+      + 'http://localhost:1235/v4/info'
+    )
   '';
 }
