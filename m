From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: Added option `sandbox` to be able to disable systemd sanboxing features
Date: Wed, 05 Aug 2020 22:28:08 +0000
Message-ID: <94756.patch.4bf631ed876b@nixpkgs.nixlore.dev>
In-Reply-To: <94756@nixpkgs.nixlore.dev>
References: <94756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94756/commits/4bf631ed876b8b63ff68c6cd3cba4a7d9ea53a03
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful to run gitea inside an lxd container.
---
 nixos/modules/services/misc/gitea.nix | 65 +++++++++++++++------------
 1 file changed, 37 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index f8bcedc94fe2..064fa28cff0a 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -29,6 +29,12 @@ in
         description = "Enable Gitea Service.";
       };
 
+      sandbox = mkOption {
+        default = true;
+        type = types.bool;
+        description = "Whether to enable systemd sandboxing.";
+      };
+
       package = mkOption {
         default = pkgs.gitea;
         type = types.package;
@@ -426,34 +432,37 @@ in
         fi
       '';
 
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = "gitea";
-        WorkingDirectory = cfg.stateDir;
-        ExecStart = "${gitea}/bin/gitea web";
-        Restart = "always";
-
-        # Filesystem
-        ProtectHome = true;
-        PrivateDevices = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-        ReadWritePaths = cfg.stateDir;
-        # Caps
-        CapabilityBoundingSet = "";
-        NoNewPrivileges = true;
-        # Misc.
-        LockPersonality = true;
-        RestrictRealtime = true;
-        PrivateMounts = true;
-        PrivateUsers = true;
-        MemoryDenyWriteExecute = true;
-        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
-        SystemCallArchitectures = "native";
-        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
-      };
+      serviceConfig = mkMerge [
+        {
+          Type = "simple";
+          User = cfg.user;
+          Group = "gitea";
+          WorkingDirectory = cfg.stateDir;
+          ExecStart = "${gitea}/bin/gitea web";
+          Restart = "always";
+        }
+        (mkIf cfg.sandbox {
+          # Filesystem
+          ProtectHome = true;
+          PrivateDevices = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          ReadWritePaths = cfg.stateDir;
+          # Caps
+          CapabilityBoundingSet = "";
+          NoNewPrivileges = true;
+          # Misc.
+          LockPersonality = true;
+          RestrictRealtime = true;
+          PrivateMounts = true;
+          PrivateUsers = true;
+          MemoryDenyWriteExecute = true;
+          SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
+          SystemCallArchitectures = "native";
+          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        })
+      ];
 
       environment = {
         USER = cfg.user;
