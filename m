From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/postgrest: add postgrest module and test
Date: Wed, 14 Sep 2022 15:10:10 +0000
Message-ID: <191201.patch.9d5bbae9b3fc@nixpkgs.nixlore.dev>
In-Reply-To: <191201@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201/commits/9d5bbae9b3fcf4867ef882c2c5e583992a5b1c0b
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/postgrest.nix | 114 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/postgrest.nix                     |  71 +++++++++++
 5 files changed, 193 insertions(+)
 create mode 100644 nixos/modules/services/networking/postgrest.nix
 create mode 100644 nixos/tests/postgrest.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09b3183e2f01..2d0534bcf07a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4456,6 +4456,12 @@
     githubId = 1847524;
     name = "Evan Stoll";
   };
+  evanpiro = {
+    email = "dev.evanpiro@gmail.com";
+    github = "EvanPiro";
+    githubId = 37887152;
+    name = "Evan Piro";
+  };
   evax = {
     email = "nixos@evax.fr";
     github = "evax";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5e520c8308cf..336bdcc7e349 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -937,6 +937,7 @@
   ./services/networking/pixiecore.nix
   ./services/networking/pleroma.nix
   ./services/networking/polipo.nix
+  ./services/networking/postgrest.nix
   ./services/networking/powerdns.nix
   ./services/networking/pppd.nix
   ./services/networking/pptpd.nix
diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
new file mode 100644
index 000000000000..1c00c3bf0b99
--- /dev/null
+++ b/nixos/modules/services/networking/postgrest.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}: let
+  cfg = config.services.postgrest;
+  inherit (lib) mkOption types literalExample mdDoc;
+in {
+  options.services.postgrest = {
+    enable = lib.mkEnableOption (mdDoc "postgrest");
+
+    dbURI = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "postgres://username:password@localhost:5432/books";
+      description = mdDoc ''
+        Full Database URI containing username, password, host, port, and database name.
+      '';
+    };
+
+    postgresUser = mkOption {
+      type = types.str;
+      example = "root";
+      description = mdDoc ''
+        Username for postgres admin.
+      '';
+    };
+    postgresPassword = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = mdDoc ''
+        Password for postgres admin.
+      '';
+    };
+    postgresHost = mkOption {
+      type = types.str;
+      default = "localhost";
+      example = "localhost";
+      description = mdDoc ''
+        Host for the database.
+      '';
+    };
+    postgresDatabase = mkOption {
+      type = types.str;
+      default = "postgres";
+      example = "books";
+      description = mdDoc ''
+        Name of the database to connect postgrest.
+      '';
+    };
+    postgresSchema = mkOption {
+      type = types.str;
+      default = "public";
+      example = "api";
+      description = mdDoc ''
+        Schema of the database.
+      '';
+    };
+    postgresPort = mkOption {
+      type = types.port;
+      default = 5432;
+      description = mdDoc ''
+        Port for the database.
+      '';
+    };
+    port = mkOption {
+      type = types.port;
+      default = 3000;
+      description = mdDoc ''
+        Port for the database.
+      '';
+    };
+    anonRole = mkOption {
+      type = types.str;
+      example = "anon";
+      description = mdDoc ''
+        Role that will access the postgrest API anonymously.
+      '';
+    };
+    extraConf = mkOption {
+      type = types.str;
+      default = "";
+      description = mdDoc ''
+        Any extra config.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.postgrest = {
+      wantedBy = ["multi-user.target"];
+      after = ["postgresql.service"];
+      script = let
+        dbURI =
+          if cfg.dbURI != null
+          then cfg.dbURI
+          else
+            let credentials =
+              if cfg.postgresPassword == null
+              then cfg.postgresUser
+              else "${cfg.postgresUser}:${cfg.postgresPassword}";
+            in "postgres://${credentials}@${cfg.postgresHost}:${toString cfg.postgresPort}/${cfg.postgresDatabase}";
+        postgrestConfig = pkgs.writeText "postgrest.conf" ''
+          db-uri = "${dbURI}"
+          server-port = ${toString cfg.port}
+          db-anon-role = "${cfg.anonRole}"
+          db-schema = "${cfg.postgresSchema}"
+          ${cfg.extraConf}
+        '';
+      in "${pkgs.haskellPackages.postgrest}/bin/postgrest ${postgrestConfig}";
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b839d539c9f5..6f768a6d205e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -542,6 +542,7 @@ in {
   postgis = handleTest ./postgis.nix {};
   postgresql = handleTest ./postgresql.nix {};
   postgresql-wal-receiver = handleTest ./postgresql-wal-receiver.nix {};
+  postgrest = handleTest ./postgrest.nix {};
   powerdns = handleTest ./powerdns.nix {};
   powerdns-admin = handleTest ./powerdns-admin.nix {};
   power-profiles-daemon = handleTest ./power-profiles-daemon.nix {};
diff --git a/nixos/tests/postgrest.nix b/nixos/tests/postgrest.nix
new file mode 100644
index 000000000000..99cedf9fd11d
--- /dev/null
+++ b/nixos/tests/postgrest.nix
@@ -0,0 +1,71 @@
+import ./make-test-python.nix ({pkgs, ...}: {
+  name = "postgrest";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [matthewcroughan evanpiro];
+  };
+
+  nodes = {
+    client = {
+      config,
+      pkgs,
+      ...
+    }: {
+      environment.systemPackages = with pkgs; [curl];
+    };
+    postgresql = {
+      config,
+      pkgs,
+      lib,
+      ...
+    }: {
+      networking.firewall.allowedTCPPorts = [config.services.postgresql.port];
+      services.postgresql = {
+        enable = true;
+        settings.listen_addresses = lib.mkForce "*";
+        initialScript = pkgs.writeText "initial-postgrest.sql" ''
+          CREATE ROLE anon nologin;
+          CREATE TABLE books (title TEXT NOT NULL);
+          INSERT INTO books VALUES ('Ulysses');
+          grant usage on schema public to anon;
+          grant select on books to anon;
+        '';
+       authentication = ''
+          host all all 192.168.1.0/24 trust
+        '';
+      };
+    };
+    postgrest = {
+      config,
+      pkgs,
+      ...
+    }: {
+      networking.firewall.allowedTCPPorts = [config.services.postgrest.port];
+      services.postgrest = {
+        port = 8079;
+        postgresUser = "postgres";
+        postgresHost = "postgresql";
+        anonRole = "anon";
+        postgresDatabase = "postgres";
+        enable = true;
+      };
+    };
+  };
+
+  testScript = {nodes, ...}: let
+    postgrestPort = toString nodes.postgrest.config.services.postgrest.port;
+    postgresqlPort = toString nodes.postgresql.config.services.postgresql.port;
+  in ''
+    start_all()
+
+    postgresql.wait_for_unit("multi-user.target")
+    postgresql.wait_for_unit("postgresql.service")
+    postgresql.wait_for_open_port(${postgresqlPort})
+
+    postgrest.wait_for_unit("multi-user.target")
+    postgrest.wait_for_unit("postgrest.service")
+    postgresql.succeed("netstat -plnt >&2")
+    postgrest.wait_for_open_port(${postgrestPort})
+
+    client.succeed("curl --fail postgrest:${postgrestPort}/books >&2")
+  '';
+})
