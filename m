From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/privatebin: Init module
Date: Fri, 26 May 2023 19:41:31 +0000
Message-ID: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
In-Reply-To: <234287@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287/commits/39510fd3ef273a4f6b6dd64c1c258eefd181ad8d
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/privatebin.nix  | 278 ++++++++++++++++++
 3 files changed, 281 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/privatebin.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index c69e8b4317ce..495542a4bb22 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -28,6 +28,8 @@
 
 - [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system. Available as [services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable).
 
+- [PrivateBin](https://privatebin.info/), an zero knowledge pastebin. Available as [services.privatebin](options.html#opt-services.privatebin.enable).
+
 - [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
 
 - [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway. Available as [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable) services.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b2035f2e6c11..a071ad6d1db3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1262,6 +1262,7 @@
   ./services/web-apps/plausible.nix
   ./services/web-apps/powerdns-admin.nix
   ./services/web-apps/prosody-filer.nix
+  ./services/web-apps/privatebin.nix
   ./services/web-apps/restya-board.nix
   ./services/web-apps/sftpgo.nix
   ./services/web-apps/rss-bridge.nix
diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
new file mode 100644
index 000000000000..8623725b780b
--- /dev/null
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -0,0 +1,278 @@
+{ lib
+, pkgs
+, config
+, ...
+}:
+with lib;
+
+let
+  user = "privatebin";
+  group = user;
+  cfg = config.services.privatebin;
+  envVar = mkOptionType {
+    name = "environment variable";
+    description = "attribute set with _env as string";
+    descriptionClass = "composite";
+    check = x: isAttrs x && x ? _env && types.nonEmptyStr.check x._env;
+  };
+  isEnv = v: isAttrs v && v ? _env && isString v._env;
+  format =
+    let
+      iniAtom = (pkgs.formats.ini {}).type/*attrsOf*/.functor.wrapped/*attrsOf*/.functor.wrapped;
+    in
+    pkgs.formats.ini { } // {
+      type = with types; attrsOf (attrsOf (either iniAtom envVar));
+    };
+
+  expire_options = finalCfg.expire_options or {};
+  expire_lines = let
+    toList = mapAttrsToList (key: value: { inherit key value; });
+    sortExpire = builtins.sort (a: b: (a.value < b.value) && a.value != 0);
+  in
+    map (v: "${v.key}=${toString v.value}") (sortExpire (toList expire_options));
+
+  toIni = generators.toINI {
+    mkKeyValue = flip generators.mkKeyValueDefault "=" rec {
+      mkValueString = v:
+        if isString v then ''"${toString v}"''
+        else if isEnv v then "\${${v._env}}"
+        else generators.mkValueStringDefault { } v;
+    };
+  };
+
+  configFile = pkgs.writeTextDir "conf.php" ''
+    ;<?php http_response_code(403); /*
+    ${toIni (builtins.removeAttrs finalCfg ["expire_options"])}
+    ${optionalString (expire_options != {}) ''
+    [expire_options]
+    ${concatStringsSep "\n" expire_lines}
+    ''}
+    ;*/
+  '';
+
+  autoDb = if !cfg.databaseSetup.enable then null else cfg.databaseSetup.kind;
+  db_config = optionalAttrs (autoDb != null) (
+    if autoDb == "mysql" then {
+      model.class = "Database";
+      model_options = {
+        dsn = "mysql:unix_socket=/run/mysqld/mysqld.sock;dbname=${user}";
+        usr = user;
+      };
+    } else if autoDb == "pgsql" then {
+      model.class = "Database";
+      model_options.dsn = "pgsql:host=/run/postgresql;port=${toString config.services.postgresql.port};dbname=${user}";
+    } else if autoDb == "sqlite" then {
+      model.class = "Database";
+      model_options.dsn = "sqlite:/var/lib/privatebin/data/db.sqlite3";
+    } else {}
+  );
+  finalCfg = recursiveUpdate cfg.settings db_config;
+in
+{
+  meta.maintainers = with lib.maintainers; [ e1mo ];
+
+  options.services.privatebin = {
+    enable = mkEnableOption (mdDoc "PrivateBin web application");
+
+    package = mkPackageOptionMD pkgs "privatebin" { };
+
+    settings = mkOption {
+      inherit (format) type;
+      default = {};
+      example = lib.literalExpression ''
+        {
+          main = {
+            name._env = "PRIVATEBIN_NAME";
+            basepath = "https://privatebin.example.com/";
+            fileupload = true;
+            syntaxhighlightingtheme = "sons-of-obsidian";
+            info = "This instance of PrivateBin is hosted on NixOS!";
+            languageselection = true;
+            icon = "none";
+            cspheader = "default-src 'none'; base-uri 'self'; form-action 'none'; manifest-src 'self'; connect-src * blob:; script-src 'self' 'unsafe-eval'; style-src 'self'; font-src 'self'; frame-ancestors 'none'; img-src 'self' data: blob:; media-src blob:; object-src blob:; sandbox allow-same-origin allow-scripts allow-forms allow-popups allow-modals allow-downloads";
+            httpwarning = true;
+          };
+          expire.default = "1day";
+          traffic = {
+            limit = 10;
+            exempted = "1.2.3.4,10.10.10/24";
+          };
+          purge = {
+            limit = 300;
+            batchsize = 10;
+          };
+          model = {
+            class = "Database";
+          };
+          model_options = {
+            dsn = "pgsql:host=localhost;dbname=privatebin";
+            tbl = "privatebin_";
+            user = "privatebin";
+            pwd._env = "PRIVATEBIN_DB_PASS";
+          };
+        }
+      '';
+      description = lib.mdDoc ''
+        Privatebin configuration as outlined in
+        <https://github.com/PrivateBin/PrivateBin/wiki/Configuration>.
+
+        Available sections are `[main]`, `[expire]`, `[expire_options]`,
+        `[formatter_options]`, `[traffic]`, `[purge]`, `[model]`,
+        `[model_options]` and `[yourls]`.
+      '';
+    };
+
+    environmentFiles = mkOption {
+      type = with types; listOf path;
+      description = lib.mdDoc "Optional files containing environment variables with secrets to be passed to the config";
+      default = [];
+    };
+
+    databaseSetup = {
+      enable = mkEnableOption (lib.mdDoc "Automatic database setup and configuration");
+      kind = mkOption {
+        type = types.enum [ "pgsql" "mysql" "sqlite" ];
+        description = lib.mdDoc "Type of database to automatically set up";
+      };
+    };
+
+    poolConfig = mkOption {
+      type = with types; attrsOf (oneOf [ str int bool ]);
+      default = {
+        "pm" = "ondemand";
+        "pm.max_children" = 10;
+        "pm.process_idle_timeout" = "30s";
+        "pm.max_requests" = 200;
+      };
+      description = lib.mdDoc ''
+        Options for the PrivateBin PHP pool. See the documentation on `php-fpm.conf`
+        for details on configuration directives.
+      '';
+    };
+
+    phpPackage = mkOption {
+      type = types.package;
+      relatedPackages = [ "php80" "php81" "php82" ];
+      default = pkgs.php81;
+      defaultText = "pkgs.php81";
+      description = lib.mdDoc ''
+        PHP package to use for this PrivateBin instance.
+      '';
+    };
+
+    phpOptions = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = lib.mdDoc ''
+        Options for PHP's php.ini file for this dokuwiki site.
+      '';
+      example = literalExpression ''
+        {
+          "opcache.interned_strings_buffer" = "8";
+          "opcache.max_accelerated_files" = "10000";
+          "opcache.memory_consumption" = "128";
+          "opcache.revalidate_freq" = "15";
+          "opcache.fast_shutdown" = "1";
+        }
+      '';
+    };
+
+    nginx = mkOption {
+      type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      default = {};
+      example = literalExpression ''
+        {
+          forceSSL = true;
+          enableACME = true;
+        }
+      '';
+      description = lib.mdDoc ''
+        Optional settings to pass to the nginx virtualHost.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.${user} = {
+      inherit group;
+
+      isSystemUser = true;
+      createHome = false;
+    };
+    users.users.${config.services.nginx.user} = mkIf config.services.nginx.enable { extraGroups = [ group ]; };
+    users.groups.${group} = { };
+
+    services.phpfpm.pools.${user} = {
+      inherit user group;
+      settings = {
+        "listen.mode" = "0660";
+        "listen.owner" = user;
+        "listen.group" = group;
+        "catch_workers_output" = true;
+        "clear_env" = false;
+      } // cfg.poolConfig;
+      phpEnv.CONFIG_PATH = "${configFile}";
+    };
+
+    services.postgresql = mkIf (autoDb == "pgsql") {
+      enable = true;
+      ensureUsers = [{
+        name = user;
+        ensurePermissions = {
+          "DATABASE \"${user}\"" = "ALL PRIVILEGES";
+        };
+      }];
+      ensureDatabases = [
+        user
+      ];
+    };
+
+    services.mysql = mkIf (autoDb == "mysql") {
+      enable = true;
+      package = mkDefault pkgs.mariadb;
+      ensureUsers = [{
+        name = user;
+        ensurePermissions = {
+          "${user}.*" = "ALL PRIVILEGES";
+        };
+      }];
+      ensureDatabases = [
+        user
+      ];
+    };
+    systemd.services."phpfpm-${user}".serviceConfig = {
+      ProtectSystem = "full";
+      PrivateTmp = true;
+      EnvironmentFile = cfg.environmentFiles;
+    };
+    systemd.tmpfiles.rules = flatten [
+      "d /var/lib/privatebin/data 0750 ${user} ${group} - -"
+    ];
+
+    services.nginx = {
+      enable = mkDefault true;
+      virtualHosts.privatebin = mkMerge [
+        cfg.nginx
+        {
+          root = mkForce "${pkgs.privatebin}/share/privatebin";
+          extraConfig = optionalString (cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME) "fastcgi_param HTTPS on;";
+          locations = {
+            "/" = {
+              index = "index.php";
+            };
+            "~ \.php$" = {
+              extraConfig = ''
+                try_files $uri $uri/ /index.php?$query_string;
+                include ${pkgs.nginx}/conf/fastcgi_params;
+                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
+                fastcgi_param REDIRECT_STATUS 200;
+                fastcgi_pass unix:${config.services.phpfpm.pools.${user}.socket};
+                ${optionalString (cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME) "fastcgi_param HTTPS on;"}
+              '';
+            };
+          };
+        }
+      ];
+    };
+  };
+}
