From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-synapse: add override for PostgreSQL database assertion
Date: Mon, 05 Jun 2023 09:40:41 +0000
Message-ID: <236062.patch.a6ba6ae00ef2@nixpkgs.nixlore.dev>
In-Reply-To: <236062@nixpkgs.nixlore.dev>
References: <236062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236062/commits/a6ba6ae00ef28c326d3aebb30ad1eee988595b6e
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option to override the (useful) assertion that PostgreSQL
must be enabled if Synapse is configured to use a database-connection
to `localhost` (or `::1`, `127.0.0.1`). It was introduced to ensure
that an upgrade to NixOS 20.03 does not result in PostgreSQL being
disabled, as it is no longer automatically enabled in the Synapse
module.

However, this assertion is problematic in more specific use-cases. For
instance, we run multiple Synapse instances on a single machine within
NixOS containers, which share the host's network namespace. In this
setup, a PostgreSQL service is running on localhost, just not defined
as part of the container's configuration. Also, this assertion
prevents running PostgreSQL through means other than the NixOS module,
or using other more complex network configurations.

Thus, this introduces an option to override this check.
---
 nixos/modules/services/matrix/synapse.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 3dca3ff94f21..2cdb6b567d07 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -17,7 +17,9 @@ let
 
   usePostgresql = cfg.settings.database.name == "psycopg2";
   hasLocalPostgresDB = let args = cfg.settings.database.args; in
-    usePostgresql && (!(args ? host) || (elem args.host [ "localhost" "127.0.0.1" "::1" ]));
+    usePostgresql
+      && !cfg.overrideLocalPostgresCheck
+      && (!(args ? host) || (elem args.host [ "localhost" "127.0.0.1" "::1" ]));
 
   registerNewMatrixUser =
     let
@@ -189,6 +191,18 @@ in {
         '';
       };
 
+      overrideLocalPostgresCheck = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Override the assertion that a local PostgreSQL instance must be
+          enabled when Synapse is configured to use a PostgreSQL running on
+          `localhost`, `::1` or `127.0.0.1`. This may be useful when e.g.,
+          running a Synapse instance in a NixOS container, which shares the
+          host's network namespace.
+        '';
+      };
+
       settings = mkOption {
         default = {};
         description = mdDoc ''
