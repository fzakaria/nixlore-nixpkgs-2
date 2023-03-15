From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/matrix-synapse: expose final matrix-synapse package via `package`-option
Date: Wed, 15 Mar 2023 12:52:16 +0000
Message-ID: <221318.patch.5a3870c212a0@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318/commits/5a3870c212a0d3f65c26ff599a261b02fe8fac6a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When extending this module, it might be necessary to run something
from the package that's used in `matrix-synapse.service` (e.g. for
workers).

Now this can be trivially done by using
`config.services.matrix-synapse.package`. Previously it was necessary to
reuse the `PYTHONPATH` from the environment of `matrix-synapse.service`,
but that one doesn't exist anymore.
---
 nixos/modules/services/matrix/synapse.nix | 29 +++++++++++++++--------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 5185e2ed8d39..f516c39d382b 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -65,7 +65,6 @@ let
     ++ lib.optional (cfg.settings.database.name == "psycopg2") "postgres";
 
   wrapped = pkgs.matrix-synapse.override {
-    matrix-synapse-unwrapped = cfg.package.unwrapped;
     extras = wantedExtras;
     inherit (cfg) plugins;
   };
@@ -170,18 +169,27 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = pkgs.matrix-synapse;
-        defaultText = literalExpression "pkgs.matrix-synapse";
         readOnly = true;
         description = lib.mdDoc ''
-          Wrapper package that gets configured through the module.
-
-          If you want to override the unwrapped package use an overlay.
+          Reference to the `matrix-synapse` wrapper with all extras
+          (e.g. for `oidc` or `saml2`) added to the `PYTHONPATH` of all executables.
+
+          This option is useful to reference the "final" `matrix-synapse` package that's
+          actually used by `matrix-synapse.service`. For instance, when using
+          workers, it's possible to run
+          `''${config.services.matrix-synapse.package}/bin/synapse_worker` and
+          no additional PYTHONPATH needs to be specified for extras or plugins configured
+          via `services.matrix-synapse`.
+
+          However, this means that this option is supposed to be only declared
+          by the `services.matrix-synapse` module itself and is thus read-only.
+          In order to modify `matrix-synapse` itself, use an overlay to override
+          `pkgs.matrix-synapse-unwrapped`.
         '';
       };
 
       extras = mkOption {
-        type = types.listOf (types.enum (lib.attrNames cfg.package.unwrapped.optional-dependencies));
+        type = types.listOf (types.enum (lib.attrNames pkgs.matrix-synapse-unwrapped.optional-dependencies));
         default = defaultExtras;
         example = literalExpression ''
           [
@@ -242,7 +250,7 @@ in {
         default = {};
         description = mdDoc ''
           The primary synapse configuration. See the
-          [sample configuration](https://github.com/matrix-org/synapse/blob/v${cfg.package.unwrapped.version}/docs/sample_config.yaml)
+          [sample configuration](https://github.com/matrix-org/synapse/blob/v${pkgs.matrix-synapse-unwrapped.version}/docs/sample_config.yaml)
           for possible values.
 
           Secrets should be passed in by using the `extraConfigFiles` option.
@@ -755,6 +763,7 @@ in {
     ];
 
     services.matrix-synapse.configFile = configFile;
+    services.matrix-synapse.package = wrapped;
 
     # default them, so they are additive
     services.matrix-synapse.settings.extras = defaultExtras;
@@ -776,7 +785,7 @@ in {
       after = [ "network.target" ] ++ optional hasLocalPostgresDB "postgresql.service";
       wantedBy = [ "multi-user.target" ];
       preStart = ''
-        ${wrapped}/bin/synapse_homeserver \
+        ${cfg.package}/bin/synapse_homeserver \
           --config-path ${configFile} \
           --keys-directory ${cfg.dataDir} \
           --generate-keys
@@ -794,7 +803,7 @@ in {
           chmod 0600 ${cfg.settings.signing_key_path}
         '')) ];
         ExecStart = ''
-          ${wrapped}/bin/synapse_homeserver \
+          ${cfg.package}/bin/synapse_homeserver \
             ${ concatMapStringsSep "\n  " (x: "--config-path ${x} \\") ([ configFile ] ++ cfg.extraConfigFiles) }
             --keys-directory ${cfg.dataDir}
         '';
