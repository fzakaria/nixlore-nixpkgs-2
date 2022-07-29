From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lemmy: improve module and add test
Date: Fri, 29 Jul 2022 09:11:43 +0000
Message-ID: <183613.patch.25303b2b20fc@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613/commits/25303b2b20fcfed266a1ea46a2291b50b71ab882
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a recent lemmy release the `jwt` Token can be generated
automatically by the database, making the need for this configuration
option obsolete.

https://github.com/LemmyNet/lemmy/pull/1790

Move the creation of the database from a script to creation through the
psql module.

Add a nixos test module for lemmy.

Co-authored-by: Ctem <c@ctem.me>
Co-authored-by: Ilan Joselevich <personal@ilanjoselevich.com>
Co-authored-by: Matthias Meschede <MMesch@users.noreply.github.com>
Co-authored-by: a-kenji <aks.kenji@protonmail.com>
---
 nixos/modules/services/web-apps/lemmy.md  |  10 +-
 nixos/modules/services/web-apps/lemmy.nix | 255 +++++++++-------------
 nixos/modules/services/web-apps/lemmy.xml |  20 +-
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/lemmy.nix                     |  35 +++
 5 files changed, 148 insertions(+), 173 deletions(-)
 create mode 100644 nixos/tests/lemmy.nix

diff --git a/nixos/modules/services/web-apps/lemmy.md b/nixos/modules/services/web-apps/lemmy.md
index e6599cd843e3..88e3175eccb8 100644
--- a/nixos/modules/services/web-apps/lemmy.md
+++ b/nixos/modules/services/web-apps/lemmy.md
@@ -13,22 +13,14 @@ services.lemmy = {
     hostname = "lemmy.union.rocks";
     database.createLocally = true;
   };
-  jwtSecretPath = "/run/secrets/lemmyJwt";
-  caddy.enable = true;
 }
 ```
 
-(note that you can use something like agenix to get your secret jwt to the specified path)
-
-this will start the backend on port 8536 and the frontend on port 1234.
-It will expose your instance with a caddy reverse proxy to the hostname you've provided.
-Postgres will be initialized on that same instance automatically.
+This will start the backend on port 8536 and the frontend on port 1234. Postgres will be initialized on that same instance automatically.
 
 ## Usage {#module-services-lemmy-usage}
 
 On first connection you will be asked to define an admin user.
 
 ## Missing {#module-services-lemmy-missing}
-
-- Exposing with nginx is not implemented yet.
 - This has been tested using a local database with a unix socket connection. Using different database settings will likely require modifications
diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 3e726149e93d..dc399caec6c8 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -10,16 +10,27 @@ in
   # `pandoc lemmy.md -t docbook --top-level-division=chapter --extract-media=media -f markdown+smart > lemmy.xml`
   meta.doc = ./lemmy.xml;
 
-  options.services.lemmy = {
+  imports = [
+    (mkRemovedOptionModule [ "services" "lemmy" "jwtSecretPath" ] "This option is no longer required because the secret gets generated automatically.")
+    (mkRemovedOptionModule [ "services" "lemmy" "caddy" ] "This option has been removed due to it being a burden on maintenance, please set up the reverse proxy independently of this service.")
+  ];
 
+  options.services.lemmy = {
     enable = mkEnableOption "lemmy a federated alternative to reddit in rust";
 
-    jwtSecretPath = mkOption {
-      type = types.path;
-      description = lib.mdDoc "Path to read the jwt secret from.";
-    };
-
     ui = {
+      package = mkOption {
+        type = types.package;
+        default = pkgs.lemmy-ui;
+        defaultText = literalExpression "pkgs.lemmy-ui";
+        description = lib.mdDoc "lemmy-ui package to use.";
+      };
+      listenAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = lib.mdDoc "The address for lemmy-ui to listen on.";
+      };
       port = mkOption {
         type = types.port;
         default = 1234;
@@ -27,7 +38,12 @@ in
       };
     };
 
-    caddy.enable = mkEnableOption "exposing lemmy with the caddy reverse proxy";
+    package = mkOption {
+      type = types.package;
+      default = pkgs.lemmy-server;
+      defaultText = literalExpression "pkgs.lemmy-server";
+      description = lib.mdDoc "lemmy-server package to use.";
+    };
 
     settings = mkOption {
       default = { };
@@ -48,6 +64,13 @@ in
           description = lib.mdDoc "Port where lemmy should listen for incoming requests.";
         };
 
+        options.listenAddress = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          example = "0.0.0.0";
+          description = lib.mdDoc "The address for lemmy to listen on.";
+        };
+
         options.federation = {
           enabled = mkEnableOption "activitypub federation";
         };
@@ -66,171 +89,107 @@ in
         };
 
         options.database.createLocally = mkEnableOption "creation of database on the instance";
-
       };
     };
-
   };
 
-  config =
-    let
-      localPostgres = (cfg.settings.database.host == "localhost" || cfg.settings.database.host == "/run/postgresql");
-    in
-    lib.mkIf cfg.enable {
-      services.lemmy.settings = (mapAttrs (name: mkDefault)
-        {
-          bind = "127.0.0.1";
-          tls_enabled = true;
-          pictrs_url = with config.services.pict-rs; "http://${address}:${toString port}";
-          actor_name_max_length = 20;
-
-          rate_limit.message = 180;
-          rate_limit.message_per_second = 60;
-          rate_limit.post = 6;
-          rate_limit.post_per_second = 600;
-          rate_limit.register = 3;
-          rate_limit.register_per_second = 3600;
-          rate_limit.image = 6;
-          rate_limit.image_per_second = 3600;
-        } // {
-        database = mapAttrs (name: mkDefault) {
-          user = "lemmy";
-          host = "/run/postgresql";
-          port = 5432;
-          database = "lemmy";
-          pool_size = 5;
-        };
-      });
-
-      services.postgresql = mkIf localPostgres {
-        enable = mkDefault true;
+  config = mkIf cfg.enable {
+    services.lemmy.settings = (mapAttrs (name: mkDefault)
+      {
+        bind = cfg.settings.listenAddress;
+        tls_enabled = true;
+        pictrs_url = with config.services.pict-rs; "http://${address}:${toString port}";
+        actor_name_max_length = 20;
+
+        rate_limit.message = 180;
+        rate_limit.message_per_second = 60;
+        rate_limit.post = 6;
+        rate_limit.post_per_second = 600;
+        rate_limit.register = 3;
+        rate_limit.register_per_second = 3600;
+        rate_limit.image = 6;
+        rate_limit.image_per_second = 3600;
+      } // {
+      database = mapAttrs (name: mkDefault) {
+        user = "lemmy";
+        host = "/run/postgresql";
+        port = 5432;
+        database = "lemmy";
+        pool_size = 5;
       };
+    });
 
-      services.pict-rs.enable = true;
-
-      services.caddy = mkIf cfg.caddy.enable {
-        enable = mkDefault true;
-        virtualHosts."${cfg.settings.hostname}" = {
-          extraConfig = ''
-            handle_path /static/* {
-              root * ${pkgs.lemmy-ui}/dist
-              file_server
-            }
-            @for_backend {
-              path /api/* /pictrs/* feeds/* nodeinfo/*
-            }
-            handle @for_backend {
-              reverse_proxy 127.0.0.1:${toString cfg.settings.port}
-            }
-            @post {
-              method POST
-            }
-            handle @post {
-              reverse_proxy 127.0.0.1:${toString cfg.settings.port}
-            }
-            @jsonld {
-              header Accept "application/activity+json"
-              header Accept "application/ld+json; profile=\"https://www.w3.org/ns/activitystreams\""
-            }
-            handle @jsonld {
-              reverse_proxy 127.0.0.1:${toString cfg.settings.port}
-            }
-            handle {
-              reverse_proxy 127.0.0.1:${toString cfg.ui.port}
-            }
-          '';
-        };
-      };
+    services.pict-rs.enable = true;
 
-      assertions = [{
-        assertion = cfg.settings.database.createLocally -> localPostgres;
-        message = "if you want to create the database locally, you need to use a local database";
-      }];
-
-      systemd.services.lemmy = {
-        description = "Lemmy server";
+    systemd.services.lemmy = {
+      description = "Lemmy server";
 
-        environment = {
-          LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
-
-          # Verify how this is used, and don't put the password in the nix store
-          LEMMY_DATABASE_URL = with cfg.settings.database;"postgres:///${database}?host=${host}";
-        };
+      environment = {
+        LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
 
-        documentation = [
-          "https://join-lemmy.org/docs/en/administration/from_scratch.html"
-          "https://join-lemmy.org/docs"
-        ];
+        # Verify how this is used, and don't put the password in the nix store
+        LEMMY_DATABASE_URL = with cfg.settings.database;"postgres:///${database}?host=${host}";
+      };
 
-        wantedBy = [ "multi-user.target" ];
+      documentation = [
+        "https://join-lemmy.org/docs/en/administration/from_scratch.html"
+        "https://join-lemmy.org/docs"
+      ];
 
-        after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
 
-        requires = lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
+      after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
 
-        # script is needed here since loadcredential is not accessible on ExecPreStart
-        script = ''
-          ${pkgs.coreutils}/bin/install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson
-          jwtSecret="$(< $CREDENTIALS_DIRECTORY/jwt_secret )"
-          ${pkgs.jq}/bin/jq ".jwt_secret = \"$jwtSecret\"" /run/lemmy/config.hjson | ${pkgs.moreutils}/bin/sponge /run/lemmy/config.hjson
-          ${pkgs.lemmy-server}/bin/lemmy_server
-        '';
+      requires = lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
 
-        serviceConfig = {
-          DynamicUser = true;
-          RuntimeDirectory = "lemmy";
-          LoadCredential = "jwt_secret:${cfg.jwtSecretPath}";
-        };
+      serviceConfig = {
+        DynamicUser = true;
+        RuntimeDirectory = "lemmy";
+        ExecStartPre = "install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson";
+        ExecStart = "${cfg.package}/bin/lemmy-server";
       };
+    };
 
-      systemd.services.lemmy-ui = {
-        description = "Lemmy ui";
+    systemd.services.lemmy-ui = {
+      description = "Lemmy ui";
 
-        environment = {
-          LEMMY_UI_HOST = "127.0.0.1:${toString cfg.ui.port}";
-          LEMMY_INTERNAL_HOST = "127.0.0.1:${toString cfg.settings.port}";
-          LEMMY_EXTERNAL_HOST = cfg.settings.hostname;
-          LEMMY_HTTPS = "false";
-        };
+      environment = {
+        LEMMY_UI_HOST = "${cfg.ui.listenAddress}:${toString cfg.ui.port}";
+        LEMMY_INTERNAL_HOST = "${cfg.settings.listenAddress}:${toString cfg.settings.port}";
+        LEMMY_EXTERNAL_HOST = cfg.settings.hostname;
+        LEMMY_HTTPS = "false";
+      };
 
-        documentation = [
-          "https://join-lemmy.org/docs/en/administration/from_scratch.html"
-          "https://join-lemmy.org/docs"
-        ];
+      documentation = [
+        "https://join-lemmy.org/docs/en/administration/from_scratch.html"
+        "https://join-lemmy.org/docs"
+      ];
 
-        wantedBy = [ "multi-user.target" ];
+      wantedBy = [ "multi-user.target" ];
 
-        after = [ "lemmy.service" ];
+      after = [ "lemmy.service" ];
 
-        requires = [ "lemmy.service" ];
+      requires = [ "lemmy.service" ];
 
-        serviceConfig = {
-          DynamicUser = true;
-          WorkingDirectory = "${pkgs.lemmy-ui}";
-          ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.lemmy-ui}/dist/js/server.js";
-        };
+      serviceConfig = {
+        DynamicUser = true;
+        WorkingDirectory = "${cfg.ui.package}";
+        ExecStart = "${pkgs.nodejs}/bin/node ${cfg.ui.package}/dist/js/server.js";
       };
+    };
 
-      systemd.services.lemmy-postgresql = mkIf cfg.settings.database.createLocally {
-        description = "Lemmy postgresql db";
-        after = [ "postgresql.service" ];
-        partOf = [ "lemmy.service" ];
-        script = with cfg.settings.database; ''
-          PSQL() {
-            ${config.services.postgresql.package}/bin/psql --port=${toString cfg.settings.database.port} "$@"
-          }
-          # check if the database already exists
-          if ! PSQL -lqt | ${pkgs.coreutils}/bin/cut -d \| -f 1 | ${pkgs.gnugrep}/bin/grep -qw ${database} ; then
-            PSQL -tAc "CREATE ROLE ${user} WITH LOGIN;"
-            PSQL -tAc "CREATE DATABASE ${database} WITH OWNER ${user};"
-          fi
-        '';
-        serviceConfig = {
-          User = config.services.postgresql.superUser;
-          Type = "oneshot";
-          RemainAfterExit = true;
-        };
-      };
+    services.postgresql = mkIf cfg.settings.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.settings.database.database ];
+      ensureUsers = [{
+        name = cfg.settings.database.user;
+        ensurePermissions."DATABASE ${cfg.settings.database.database}" = "ALL PRIVILEGES";
+      }];
     };
 
+    assertions = [{
+      assertion = cfg.settings.database.createLocally -> (cfg.settings.database.host == "localhost" || cfg.settings.database.host == "/run/postgresql");
+      message = "In order to use database.createLocally, you need to use a local database";
+    }];
+  };
 }
diff --git a/nixos/modules/services/web-apps/lemmy.xml b/nixos/modules/services/web-apps/lemmy.xml
index 0be9fb8aefa9..6ed15c15db08 100644
--- a/nixos/modules/services/web-apps/lemmy.xml
+++ b/nixos/modules/services/web-apps/lemmy.xml
@@ -8,26 +8,19 @@
     <para>
       the minimum to start lemmy is
     </para>
-    <programlisting language="bash">
+    <programlisting language="nix">
 services.lemmy = {
   enable = true;
   settings = {
     hostname = &quot;lemmy.union.rocks&quot;;
     database.createLocally = true;
   };
-  jwtSecretPath = &quot;/run/secrets/lemmyJwt&quot;;
-  caddy.enable = true;
 }
 </programlisting>
     <para>
-      (note that you can use something like agenix to get your secret
-      jwt to the specified path)
-    </para>
-    <para>
-      this will start the backend on port 8536 and the frontend on port
-      1234. It will expose your instance with a caddy reverse proxy to
-      the hostname you’ve provided. Postgres will be initialized on that
-      same instance automatically.
+      This will start the backend on port 8536 and the frontend on port
+      1234. Postgres will be initialized on that same instance
+      automatically.
     </para>
   </section>
   <section xml:id="module-services-lemmy-usage">
@@ -39,11 +32,6 @@ services.lemmy = {
   <section xml:id="module-services-lemmy-missing">
     <title>Missing</title>
     <itemizedlist spacing="compact">
-      <listitem>
-        <para>
-          Exposing with nginx is not implemented yet.
-        </para>
-      </listitem>
       <listitem>
         <para>
           This has been tested using a local database with a unix socket
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 06210095cfce..2b4ac8ead9ea 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -274,6 +274,7 @@ in {
   kubernetes = handleTestOn ["x86_64-linux"] ./kubernetes {};
   latestKernel.login = handleTest ./login.nix { latestKernel = true; };
   leaps = handleTest ./leaps.nix {};
+  lemmy = handleTest ./lemmy.nix {};
   libinput = handleTest ./libinput.nix {};
   libreddit = handleTest ./libreddit.nix {};
   libresprite = handleTest ./libresprite.nix {};
diff --git a/nixos/tests/lemmy.nix b/nixos/tests/lemmy.nix
new file mode 100644
index 000000000000..af9a5ca0c5dd
--- /dev/null
+++ b/nixos/tests/lemmy.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+  rec {
+    name = "lemmy";
+    meta = with lib.maintainers; { maintainers = [ ]; };
+
+    nodes.default = {
+      services.lemmy = {
+        enable = true;
+        ui = {
+          port = 1234;
+          listenAddress = "127.0.0.0";
+        };
+        settings = {
+          hostname = "example.com";
+          port = 8536;
+          listenAddress = "127.0.0.0";
+        };
+      };
+
+      # pict-rs seems to need more than 1025114112 bytes
+      virtualisation.memorySize = 2000;
+    };
+
+    testScript = ''
+      # Wait for backend service to start
+      machine.wait_for_unit("lemmy.service")
+      machine.wait_for_open_port(${toString nodes.default.services.lemmy.settings.port})
+      # Wait for webui services to start
+      machine.wait_for_unit("lemmy-ui.service")
+      machine.wait_for_open_port(${toString nodes.default.services.lemmy.ui.port})
+      # curl the backend's API and the webui
+      machine.succeed("curl --fail ${nodes.default.services.lemmy.settings.listenAddress}:${toString nodes.default.services.lemmy.settings.port}/api/v3/site")
+      machine.succeed("curl --fail ${nodes.default.services.lemmy.ui.listenAddress}:${toString nodes.default.services.lemmy.ui.port}")
+    '';
+  })
