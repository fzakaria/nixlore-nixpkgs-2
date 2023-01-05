From: "Olivier Marty" <omarty@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fishnet: init
Date: Thu, 05 Jan 2023 15:18:39 +0000
Message-ID: <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
In-Reply-To: <209181@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181/commits/280d14369c262bab1f37eea6466cf57753141c5b
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/fishnet.nix       | 140 ++++++++++++++++++
 3 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/misc/fishnet.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index cfd0395ae33d..775dc38ebe30 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -94,6 +94,8 @@
 
 - [Corteza](https://cortezaproject.org/), a low-code platform. Available as [services.corteza](#opt-services.corteza.enable).
 
+- [fishnet](https://github.com/lichess-org/fishnet), distributed Stockfish analysis for [https://lichess.org](lichess.org).
+
 - [Warpgate](https://warpgate.null.page), a SSH, HTTPS, MySQL and Postgres bastion. Available as [services.warpgate](#opt-services.warpgate.enable). Note that you need to run `warpgate recover-access` to recover builtin admin account, as the initialisation script uses a throwaway value to initialise its database.
 
 - [TuneD](https://tuned-project.org/), a system tuning service for Linux. Available as [services.tuned](#opt-services.tuned.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4e385e1ac485..88e9c14fe984 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -839,6 +839,7 @@
   ./services/misc/evdevremapkeys.nix
   ./services/misc/evremap.nix
   ./services/misc/felix.nix
+  ./services/misc/fishnet.nix
   ./services/misc/flaresolverr.nix
   ./services/misc/forgejo.nix
   ./services/misc/freeswitch.nix
diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
new file mode 100644
index 000000000000..5143481ff196
--- /dev/null
+++ b/nixos/modules/services/misc/fishnet.nix
@@ -0,0 +1,140 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.fishnet;
+
+  format = pkgs.formats.ini {
+    # Skip null values.
+    mkKeyValue = k: v: lib.optionalString (v != null) (lib.generators.mkKeyValueDefault { } "=" k v);
+  };
+in
+{
+
+  ###### interface
+
+  options.services.fishnet = {
+    enable = lib.mkEnableOption "fishnet: distributed Stockfish analysis for lichess.org";
+
+    package = lib.mkPackageOption pkgs "fishnet" { };
+
+    # This option cannot be set from the ini configuration file (as of fishnet v2.7.1).
+    keyfile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to file containing the fishnet key.
+        See https://lichess.org/get-fishnet
+        Either settings.fishnet.key or keyfile must be set.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+
+        options.fishnet = {
+          key = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            description = ''
+              Fishnet key.
+              See https://lichess.org/get-fishnet
+              Either settings.fishnet.key or keyfile must be set.
+            '';
+          };
+
+          cores = lib.mkOption {
+            type = lib.types.either lib.types.int (
+              lib.types.enum [
+                "auto"
+                "all"
+              ]
+            );
+            default = "auto";
+            description = ''
+              Number of logical CPU cores to use for engine processes (or
+              "auto" for all cores but one, or "all" for all cores).
+            '';
+          };
+
+          systembacklog = lib.mkOption {
+            type = lib.types.str;
+            default = "0";
+            example = [
+              "2h"
+              "short"
+              "long"
+            ];
+            description = ''
+              Prefer to run low-priority jobs only if older than this duration.
+            '';
+          };
+
+          userbacklog = lib.mkOption {
+            type = lib.types.str;
+            default = "0";
+            example = [
+              "120s"
+              "short"
+              "long"
+            ];
+            description = ''
+              Prefer to run high-priority jobs only if older than this duration.
+            '';
+          };
+        };
+      };
+
+      default = { };
+
+      description = ''
+        Configuration for `fishnet`. See `fishnet -h`.
+      '';
+    };
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+    assertions = lib.singleton {
+      assertion = (cfg.settings.fishnet.key == null) != (cfg.keyfile == null);
+      message = "Either settings.fishnet.key or keyfile must be set.";
+    };
+
+    systemd.services.fishnet = {
+      description = "Fishnet client";
+
+      serviceConfig =
+        let
+          stateDirectory = "fishnet";
+        in
+        {
+          ExecStart = "${cfg.package}/bin/fishnet --conf ${format.generate "fishnet.ini" cfg.settings} ${
+            lib.optionalString (cfg.keyfile != null) "--key-file ${lib.escapeShellArg cfg.keyfile}"
+          } --stats-file /var/lib/${stateDirectory}/fishnet-stats run";
+
+          ProtectHome = true;
+          DynamicUser = true;
+          StateDirectory = stateDirectory;
+
+          # From `fishnet systemd`, settings implied from DynamicUser were removed.
+          KillMode = "mixed";
+          Nice = 5;
+          CapabilityBoundingSet = "";
+          PrivateDevices = true;
+          DevicePolicy = "closed";
+          Restart = "on-failure";
+        };
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+
+  meta.maintainers = lib.maintainers.oliviermarty;
+}
