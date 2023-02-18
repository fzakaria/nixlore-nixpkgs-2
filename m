From: "Camille M. (genesis)" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/overleaf: init
Date: Sat, 18 Feb 2023 00:19:24 +0000
Message-ID: <216889.patch.fdf5d705fea9@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889/commits/fdf5d705fea9c6f7f7c3a90717802c1128ba97ce
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/overleaf.nix | 307 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/overleaf.nix                     |  32 ++
 4 files changed, 341 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/overleaf.nix
 create mode 100644 nixos/tests/overleaf.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ccac2aacbd43..aa83a3e87f81 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1442,6 +1442,7 @@
   ./services/web-apps/mobilizon.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
+  ./services/web-apps/overleaf.nix
   ./services/web-apps/peering-manager.nix
   ./services/web-apps/peertube.nix
   ./services/web-apps/pgpkeyserver-lite.nix
diff --git a/nixos/modules/services/web-apps/overleaf.nix b/nixos/modules/services/web-apps/overleaf.nix
new file mode 100644
index 000000000000..de0ea54a6812
--- /dev/null
+++ b/nixos/modules/services/web-apps/overleaf.nix
@@ -0,0 +1,307 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+let
+  cfg = config.services.overleaf;
+
+  overleafServices = [
+    "chat"
+    "clsi"
+    "contacts"
+    "docstore"
+    "document-updater"
+    "filestore"
+    "notifications"
+    "project-history"
+    "real-time"
+    "web"
+  ] ++ (optional (cfg.dicts != [ ]) "spelling");
+in
+
+{
+  meta.maintainers = with maintainers; [
+    julienmalka
+    camillemndn
+  ];
+
+  options.services.overleaf = {
+    enable = mkEnableOption (''Overleaf'');
+
+    hostname = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "overleaf.org";
+      description = ''This enable a default nginx reverse proxy configuration.'';
+    };
+
+    redis.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''Redis is enabled by default.'';
+    };
+
+    mongodb = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''MongoDB is enabled by default.'';
+      };
+
+      package = mkOption {
+        type = types.package;
+        example = literalExpression "pkgs.ferretdb";
+        default = pkgs.ferretdb;
+        defaultText = "pkgs.ferretdb";
+        description = "MongoDB/FerretDB package to use.";
+      };
+    };
+
+    texlivePackage = mkOption {
+      type = types.package;
+      default = pkgs.texliveMedium;
+      defaultText = literalExpression "pkgs.textliveMedium";
+      example = literalExpression "pkgs.texliveFull";
+      description = ''
+        The package for TeX Live. See
+        <https://search.nixos.org/packages?query=texlive>
+        for available options.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule { freeformType = with types; attrsOf str; };
+      default = { };
+      example = {
+        OVERLEAF_REDIS_HOST = "localhost";
+        OVERLEAF_REDIS_PORT = "6379";
+        WEB_HOST = "localhost";
+        WEB_PORT = "3032";
+        GRACEFUL_SHUTDOWN_DELAY = "0";
+        OVERLEAF_SITE_URL = "https://overleaf.example.org";
+        OVERLEAF_ADMIN_EMAIL = "overleaf@example.org";
+        OVERLEAF_SITE_LANGUAGE = "fr";
+        OVERLEAF_APP_NAME = "My self-hosted Overleaf instance";
+        OVERLEAF_EMAIL_FROM_ADDRESS = "overleaf@example.org";
+        OVERLEAF_EMAIL_SMTP_HOST = "mail.example.org";
+        OVERLEAF_EMAIL_SMTP_PORT = "587";
+        OVERLEAF_EMAIL_SMTP_SECURE = "true";
+        OVERLEAF_EMAIL_SMTP_USER = "overleaf";
+        OVERLEAF_GITBRIDGE_PORT = "3029";
+        ADMIN_PRIVILEGE_AVAILABLE = "true";
+      };
+      description = ''
+        Additional configuration for Overleaf, see
+        <https://github.com/overleaf/overleaf/blob/main/server-ce/config/settings.js>
+        for supported values.
+      '';
+    };
+
+    secrets = mkOption {
+      type = types.submodule { freeformType = with types; attrsOf str; };
+      default = { };
+      example = {
+        WEB_API_PASSWORD = "/etc/secrets/web_api_pass";
+        OVERLEAF_REDIS_PASS = "/run/secrets/overleaf_redis";
+        OVERLEAF_SESSION_SECRET = "/run/secrets/overleaf_session";
+        STAGING_PASSWORD_FILE = "/run/secrets/overleaf_staging";
+        OVERLEAF_EMAIL_SMTP_PASS = "/run/secrets/mail/overleaf.example.org";
+      };
+      description = ''
+        Secrets for Overleaf, see
+        <https://github.com/overleaf/overleaf/blob/main/server-ce/config/settings.js>
+        for supported values.
+      '';
+    };
+
+    path = mkOption {
+      type = with types; listOf package;
+      default = [ ];
+      example = literalExpression "with pkgs; [ qpdf ]";
+      description = ''
+        Additional packages to place in the path of the Overleaf services.
+      '';
+    };
+
+    latexmkrc = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the LaTeX configuration file,
+        .latexmkrc.
+      '';
+    };
+
+    dicts = mkOption {
+      type = with types; listOf package;
+      default = [ ];
+      example = literalExpression ''with pkgs.aspellDicts; [ en fr ]'';
+      description = ''
+        Additional languages to add to overleaf spell check engine,
+        based on aspell.
+      '';
+    };
+
+    dockerSandboxes.enable = mkEnableOption (''
+      Docker sandboxed compiles, provided the user adds
+        ```virtualization.docker.enable = true;```
+      to their configuration. It avoids read-access to all the filesystem by any Overleaf user.
+    '');
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      warnings = (
+        optional (cfg.enable && !cfg.dockerSandboxes.enable) ''
+          Enabling services.overleaf.enable but not services.overleaf.dockerSandboxes.enable is insecure because it gives read-access to the filesystem to any Overleaf user upon compilation.
+        ''
+      );
+
+      services.overleaf.settings = {
+        NODE_ENV = "production";
+        OVERLEAF_CONFIG = "${pkgs.overleaf}/share/server-ce/config/settings.js";
+        DATA_DIR = mkDefault "/var/lib/overleaf";
+        OVERLEAF_MONGO_URL = mkDefault "mongodb://127.0.0.1:27017/overleaf";
+        OVERLEAF_REDIS_PATH = mkDefault "/run/redis-overleaf/redis.sock";
+        WEB_PORT = mkDefault "3032";
+        WEB_API_USER = mkDefault "overleaf";
+        GRACEFUL_SHUTDOWN_DELAY = mkDefault "0";
+        OVERLEAF_FPH_DISPLAY_NEW_PROJECTS = mkDefault "true";
+        SANDBOXED_COMPILES = mkIf cfg.dockerSandboxes.enable "true";
+        TEX_LIVE_DOCKER_IMAGE = mkIf cfg.dockerSandboxes.enable "texlive/texlive";
+      };
+
+      systemd.targets.overleaf.requires = map (service: "overleaf-${service}.service") overleafServices;
+
+      systemd.services =
+        let
+          activateServices = service: {
+            "overleaf-${service}" = {
+              description = "Overleaf ${service}";
+              wantedBy = [
+                "overleaf.target"
+                "multi-user.target"
+              ];
+              environment = cfg.settings;
+              path =
+                with pkgs;
+                [
+                  cfg.texlivePackage
+                  qpdf
+                  (aspellWithDicts (ps: cfg.dicts))
+                ]
+                ++ cfg.path;
+              serviceConfig = {
+                Type = "simple";
+                ExecStart = pkgs.writeShellScript "overleaf-${service}" ''
+                  # This sources the secrets as environment variables, less secure but avoids a patch:
+                  for secret in $(ls $CREDENTIALS_DIRECTORY)
+                  do
+                    export $secret=$(cat $CREDENTIALS_DIRECTORY/$secret)
+                  done
+
+                  # This softlinks the LaTeX configuration files to the home of Overleaf:
+                  ${optionalString (cfg.latexmkrc != "") "ln -sf ${cfg.latexmkrc} /var/lib/overleaf/.latexmkrc"}
+
+                  exec ${pkgs.overleaf}/bin/overleaf-${service}
+                '';
+                StateDirectory = "overleaf";
+                WorkingDirectory = "/var/lib/overleaf";
+                User = "overleaf";
+                LoadCredential = mapAttrsToList (name: path: "${name}:${path}") cfg.secrets;
+                SupplementaryGroups = mkIf cfg.dockerSandboxes.enable [ "docker" ];
+                ProtectHome = true;
+                ProtectSystem = "strict";
+                NoNewPrivileges = true;
+                PrivateDevices = true;
+                ProtectHostname = true;
+                ProtectClock = true;
+                ProtectKernelTunables = true;
+                ProtectKernelModules = true;
+                ProtectKernelLogs = true;
+                ProtectControlGroups = true;
+                Restart = "on-failure";
+              };
+            };
+          };
+        in
+        mkMerge (map activateServices overleafServices);
+
+      users.users.overleaf = {
+        isSystemUser = true;
+        group = "overleaf";
+        home = "/var/lib/overleaf";
+        createHome = true;
+      };
+
+      users.groups.overleaf = { };
+
+      services.nginx = mkIf (isString cfg.hostname) {
+        enable = true;
+        recommendedOptimisation = mkDefault true;
+        recommendedGzipSettings = mkDefault true;
+
+        virtualHosts."${cfg.hostname}" = {
+          locations."/" = {
+            proxyPass = "http://localhost:${cfg.settings.WEB_PORT}";
+            proxyWebsockets = true;
+          };
+          locations."/socket.io" = {
+            proxyPass = "http://localhost:3026";
+            proxyWebsockets = true;
+            extraConfig = ''
+              proxy_read_timeout 10m;
+              proxy_send_timeout 10m;
+            '';
+          };
+        };
+      };
+
+      services.redis.servers.overleaf = mkIf cfg.redis.enable {
+        enable = true;
+        user = "overleaf";
+        port = 0;
+      };
+    }
+
+    (mkIf (cfg.mongodb.enable && cfg.mongodb.package.pname == "mongodb") {
+      services.mongodb = {
+        enable = true;
+        inherit (cfg.mongodb) package;
+      };
+    })
+
+    (mkIf (cfg.mongodb.enable && cfg.mongodb.package.pname == "ferretdb") {
+      services.ferretdb = {
+        enable = true;
+        inherit (cfg.mongodb) package;
+      };
+      systemd.services.ferretdb.serviceConfig.ExecStart = mkForce "${cfg.mongodb.package}/bin/ferretdb --postgresql-url=\"postgres://localhost/ferretdb?host=/run/postgresql\"";
+      systemd.services.postgresql.environment.LC_ALL = "en_US.UTF-8";
+
+      users.users.ferretdb = {
+        isSystemUser = true;
+        group = "ferretdb";
+        home = "/var/lib/ferretdb";
+        createHome = true;
+      };
+
+      users.groups.ferretdb = { };
+
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "ferretdb" ];
+        ensureUsers = [
+          {
+            name = "ferretdb";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    })
+  ]);
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 36eb093a0bf0..456aee4a445c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -719,6 +719,7 @@ in {
   osquery = handleTestOn ["x86_64-linux"] ./osquery.nix {};
   osrm-backend = handleTest ./osrm-backend.nix {};
   overlayfs = handleTest ./overlayfs.nix {};
+  overleaf = handleTest ./overleaf.nix {};
   pacemaker = handleTest ./pacemaker.nix {};
   packagekit = handleTest ./packagekit.nix {};
   pam-file-contents = handleTest ./pam/pam-file-contents.nix {};
diff --git a/nixos/tests/overleaf.nix b/nixos/tests/overleaf.nix
new file mode 100644
index 000000000000..92136a34b3df
--- /dev/null
+++ b/nixos/tests/overleaf.nix
@@ -0,0 +1,32 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+
+  {
+    name = "overleaf";
+    meta.maintainers = with lib.maintainers; [
+      camillemndn
+      julienmalka
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.overleaf = {
+          enable = true;
+          secrets.WEB_API_PASSWORD = "/etc/overleaf/apipass";
+        };
+
+        environment.etc."overleaf/apipass".text = "mypassword";
+      };
+
+    enableOCR = true;
+
+    testScript = ''
+      machine.start()
+
+      with subtest("Start Overleaf unit"):
+        machine.wait_for_unit("overleaf-web.service")
+        machine.wait_for_open_port(3032)
+    '';
+  }
+)
