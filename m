From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Mon, 05 Jul 2021 00:24:53 +0000
Message-ID: <129285.patch.1a0e94de8c94@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285/commits/1a0e94de8c9414d116f7dea5fdf79928cbeb820a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 48ff4c2a48ef..fdf42538ed56 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -226,6 +226,15 @@ in
           By default, syscall groups (i.e. attribute names starting with `@`) are added
           _before_ negated groups (i.e. `~@` as prefix) _before_ syscall names
           and negations.
+          '';
+        };
+
+      upgradeFrom = mkOption {
+        type = types.nullOr types.package;
+        default = null;
+        example = literalExpression "pkgs.postgresql_11";
+        description = ''
+          PostgreSQL package that you're upgrading from (this will automatically call pg_upgrade)
         '';
       };
 
@@ -750,6 +759,15 @@ in
           # Initialise the database.
           initdb -U ${cfg.superUser} ${escapeShellArgs cfg.initdbArgs}
 
+          ${optionalString (cfg.upgradeFrom != null) ''
+            if [ -e "/var/lib/postgresql/${cfg.upgradeFrom.psqlSchema}" ]; then
+              mkdir -p /tmp/pg_upgrade
+              pushd /tmp/pg_upgrade
+              pg_upgrade -b "${cfg.upgradeFrom}/bin" -d "/var/lib/postgresql/${cfg.upgradeFrom.psqlSchema}/" -D "${cfg.dataDir}"
+              popd
+            fi
+          ''}
+
           # See postStart!
           touch "${cfg.dataDir}/.first_startup"
         fi
@@ -816,6 +834,7 @@ in
           # Give Postgres a decent amount of time to clean up after
           # receiving systemd's SIGINT.
           TimeoutSec = 120;
+          TimeoutStartSec = 3600;
 
           ExecStart = "${cfg.finalPackage}/bin/postgres";
 
