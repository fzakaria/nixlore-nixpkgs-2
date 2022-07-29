From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! lemmy: improve module and add test
Date: Fri, 29 Jul 2022 09:11:46 +0000
Message-ID: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613/commits/a39ae5cfd5dc7958bc178328e2b7cdbbed191bd8
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lemmy.nix | 156 +++++++++++-----------
 1 file changed, 78 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 1fe4261422b8..b7e0ff5b3d02 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -91,105 +91,105 @@ in
         };
       };
     };
+  };
 
-    config = mkIf cfg.enable {
-      services.lemmy.settings = (mapAttrs (name: mkDefault)
-        {
-          bind = cfg.settings.listenAddress;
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
+      };
+    });
 
-      services.pict-rs.enable = true;
+    services.pict-rs.enable = true;
 
-      systemd.services.lemmy = {
-        description = "Lemmy server";
+    systemd.services.lemmy = {
+      description = "Lemmy server";
 
-        environment = {
-          LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
+      environment = {
+        LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
 
-          # Verify how this is used, and don't put the password in the nix store
-          LEMMY_DATABASE_URL = with cfg.settings.database;"postgres:///${database}?host=${host}";
-        };
+        # Verify how this is used, and don't put the password in the nix store
+        LEMMY_DATABASE_URL = with cfg.settings.database;"postgres:///${database}?host=${host}";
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
 
-        after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
+      after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
 
-        requires = lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
+      requires = lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
 
-        serviceConfig = {
-          DynamicUser = true;
-          RuntimeDirectory = "lemmy";
-          ExecStartPre = "install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson";
-          ExecStart = "${cfg.package}/bin/lemmy-server";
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
-
-        environment = {
-          LEMMY_UI_HOST = "${cfg.ui.listenAddress}:${toString cfg.ui.port}";
-          LEMMY_INTERNAL_HOST = "${cfg.settings.listenAddress}:${toString cfg.settings.port}";
-          LEMMY_EXTERNAL_HOST = cfg.settings.hostname;
-          LEMMY_HTTPS = "false";
-        };
+    systemd.services.lemmy-ui = {
+      description = "Lemmy ui";
 
-        documentation = [
-          "https://join-lemmy.org/docs/en/administration/from_scratch.html"
-          "https://join-lemmy.org/docs"
-        ];
+      environment = {
+        LEMMY_UI_HOST = "${cfg.ui.listenAddress}:${toString cfg.ui.port}";
+        LEMMY_INTERNAL_HOST = "${cfg.settings.listenAddress}:${toString cfg.settings.port}";
+        LEMMY_EXTERNAL_HOST = cfg.settings.hostname;
+        LEMMY_HTTPS = "false";
+      };
 
-        wantedBy = [ "multi-user.target" ];
+      documentation = [
+        "https://join-lemmy.org/docs/en/administration/from_scratch.html"
+        "https://join-lemmy.org/docs"
+      ];
 
-        after = [ "lemmy.service" ];
+      wantedBy = [ "multi-user.target" ];
 
-        requires = [ "lemmy.service" ];
+      after = [ "lemmy.service" ];
 
-        serviceConfig = {
-          DynamicUser = true;
-          WorkingDirectory = "${cfg.ui.package}";
-          ExecStart = "${pkgs.nodejs}/bin/node ${cfg.ui.package}/dist/js/server.js";
-        };
-      };
+      requires = [ "lemmy.service" ];
 
-      services.postgresql = mkIf cfg.settings.database.createLocally {
-        enable = true;
-        ensureDatabases = [ cfg.settings.database.database ];
-        ensureUsers = [{
-          name = cfg.settings.database.user;
-          ensurePermissions."DATABASE ${cfg.settings.database.database}" = "ALL PRIVILEGES";
-        }];
+      serviceConfig = {
+        DynamicUser = true;
+        WorkingDirectory = "${cfg.ui.package}";
+        ExecStart = "${pkgs.nodejs}/bin/node ${cfg.ui.package}/dist/js/server.js";
       };
+    };
 
-      assertions = [{
-        assertion = cfg.settings.database.createLocally -> (cfg.settings.database.host == "localhost" || cfg.settings.database.host == "/run/postgresql");
-        message = "In order to use database.createLocally, you need to use a local database";
+    services.postgresql = mkIf cfg.settings.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.settings.database.database ];
+      ensureUsers = [{
+        name = cfg.settings.database.user;
+        ensurePermissions."DATABASE ${cfg.settings.database.database}" = "ALL PRIVILEGES";
       }];
     };
+
+    assertions = [{
+      assertion = cfg.settings.database.createLocally -> (cfg.settings.database.host == "localhost" || cfg.settings.database.host == "/run/postgresql");
+      message = "In order to use database.createLocally, you need to use a local database";
+    }];
   };
 }
