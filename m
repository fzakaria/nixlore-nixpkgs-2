From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/matrix-synapse-diskspace-janitor: init
Date: Sat, 25 Feb 2023 02:59:47 +0000
Message-ID: <218145.patch.65e1e95e1f59@nixpkgs.nixlore.dev>
In-Reply-To: <218145@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145/commits/65e1e95e1f591aabff835fd7bb024cd4462b62df
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../matrix/synapse-diskspace-janitor.nix      | 110 ++++++++++++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/matrix/synapse-diskspace-janitor.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 108ab5d4f318..3a340520a1c7 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,6 +356,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      synapse-diskspace-janitor = 400; # TODO: change to next sequential before merge!!!!!!!!!!!!!
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -667,6 +668,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      synapse-diskspace-janitor = 400; # TODO: change to next sequential before merge!!!!!!!!!!!!!
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a19b0f7ea908..091c5650a2d9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -568,6 +568,7 @@
   ./services/matrix/mx-puppet-discord.nix
   ./services/matrix/pantalaimon.nix
   ./services/matrix/synapse.nix
+  ./services/matrix/synapse-diskspace-janitor.nix
   ./services/misc/airsonic.nix
   ./services/misc/ananicy.nix
   ./services/misc/ankisyncd.nix
diff --git a/nixos/modules/services/matrix/synapse-diskspace-janitor.nix b/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
new file mode 100644
index 000000000000..b10d809eb06c
--- /dev/null
+++ b/nixos/modules/services/matrix/synapse-diskspace-janitor.nix
@@ -0,0 +1,110 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.matrix-synapse-diskspace-janitor;
+
+  format = pkgs.formats.json { };
+  configFile = format.generate "synapse-diskspace-janitor-config.json" cfg.settings;
+in
+{
+  meta.maintainers = with maintainers; [ ckie ];
+  options.services.matrix-synapse-diskspace-janitor = {
+    enable = mkEnableOption (lib.mdDoc "matrix-synapse-diskspace-janitor");
+    package = mkOption {
+      type = types.package;
+      default = pkgs.matrix-synapse-tools.matrix-synapse-diskspace-janitor;
+      defaultText = lib.literalExpression "pkgs.matrix-synapse-tools.matrix-synapse-diskspace-janitor";
+      description = lib.mdDoc "matrix-synapse-diskspace-janitor package to use";
+    };
+
+    adminTokenFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = lib.mdDoc ''
+        Path to a file containing the value of `MatrixAdminToken`. This should be used
+        to avoid exposing the `MatrixAdminToken` to the Nix store.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = format.type;
+      };
+      default = { };
+      description = lib.mdDoc ''
+        Generates the configuration file. Refer to
+        <https://git.cyberia.club/cyberia/matrix-synapse-diskspace-janitor#configuration-overview>
+        for details on supported values.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/matrix-synapse-diskspace-janitor";
+      description = lib.mdDoc ''
+        Data directory for matrix-synapse-diskspace-janitor.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # error: evaluation aborted with the following error message: 'Group name 'matrix-synapse-diskspace-janitor' is longer than 31 characters which is not allowed!'
+    users.users.synapse-diskspace-janitor = {
+      group = "matrix-synapse";
+      home = cfg.dataDir;
+      createHome = true;
+      uid = config.ids.uids.synapse-diskspace-janitor;
+    };
+
+    systemd.services.matrix-synapse-diskspace-janitor = {
+      description = "Matrix Synapse Disk Space Janitor";
+      documentation = [ "https://git.cyberia.club/cyberia/matrix-synapse-diskspace-janitor" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      script = ''
+        ${lib.optionalString (cfg.adminTokenFile != null) ''
+          # Environment variables override the config file.
+          export JANITOR_MATRIXADMINTOKEN=$(cat "''${CREDENTIALS_DIRECTORY}/admin-token-file")
+        ''}
+
+        ln -fs "${configFile}" config.json
+        rm frontend; ln -fs "${cfg.package.src}/frontend" frontend
+        exec ${cfg.package}/bin/matrix-synapse-diskspace-janitor
+      '';
+
+      serviceConfig = {
+        LoadCredential = lib.mkIf (cfg.adminTokenFile != null) "admin-token-file:${cfg.adminTokenFile}";
+
+        StateDirectory = "matrix-synapse-diskspace-janitor";
+        WorkingDirectory = "/var/lib/matrix-synapse-diskspace-janitor";
+        # DynamicUser = true;
+        User = "synapse-diskspace-janitor";
+        Group = "matrix-synapse";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        Restart = "on-failure";
+        RestartSec = 10;
+        StartLimitBurst = 5;
+      };
+    };
+  };
+}
