From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/79] nixos/containers-next: implement proper user-namespacing support
Date: Tue, 05 Oct 2021 19:46:43 +0000
Message-ID: <140669.patch.8811e178112c@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/8811e178112c1894a2393f0debe5e7a742a03daf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we're doing it correct user-namespacing here as well, for that a few
filesystem-fixes had to be applied.

For more context, please refer to https://github.com/NixOS/nixpkgs/pull/67336
Also credits go to the author of the aforementioned PR, I basically
pulled these changes into this branch.
---
 nixos/modules/tasks/filesystems.nix              | 12 ++++++------
 nixos/modules/virtualisation/containers-next.nix |  7 +++----
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 225bcbe58e01..cdd368b694b0 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -365,12 +365,6 @@ in
 
     # Sync mount options with systemd's src/core/mount-setup.c: mount_table.
     boot.specialFileSystems = {
-      "/proc" = { fsType = "proc"; options = [ "nosuid" "noexec" "nodev" ]; };
-      "/run" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=755" "size=${config.boot.runSize}" ]; };
-      "/dev" = { fsType = "devtmpfs"; options = [ "nosuid" "strictatime" "mode=755" "size=${config.boot.devSize}" ]; };
-      "/dev/shm" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=1777" "size=${config.boot.devShmSize}" ]; };
-      "/dev/pts" = { fsType = "devpts"; options = [ "nosuid" "noexec" "mode=620" "ptmxmode=0666" "gid=${toString config.ids.gids.tty}" ]; };
-
       # To hold secrets that shouldn't be written to disk
       "/run/keys" = { fsType = "ramfs"; options = [ "nosuid" "nodev" "mode=750" ]; };
     } // optionalAttrs (!config.boot.isContainer) {
@@ -378,6 +372,12 @@ in
       # kinds of weird issues (most noticeably, waiting for host disk device
       # nodes).
       "/sys" = { fsType = "sysfs"; options = [ "nosuid" "noexec" "nodev" ]; };
+
+      "/proc" = { fsType = "proc"; options = [ "nosuid" "noexec" "nodev" ]; };
+      "/run" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=755" "size=${config.boot.runSize}" ]; };
+      "/dev" = { fsType = "devtmpfs"; options = [ "nosuid" "strictatime" "mode=755" "size=${config.boot.devSize}" ]; };
+      "/dev/shm" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=1777" "size=${config.boot.devShmSize}" ]; };
+      "/dev/pts" = { fsType = "devpts"; options = [ "nosuid" "noexec" "mode=620" "ptmxmode=0666" "gid=${toString config.ids.gids.tty}" ]; };
     };
 
   };
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 163d0b207ae4..d80a0ea89195 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -195,7 +195,7 @@ let
           Ephemeral = yesNo config.ephemeral;
           KillSignal = "SIGRTMIN+3";
           X-ActivationStrategy = config.activation.strategy;
-          PrivateUsers = mkDefault "yes";
+          PrivateUsers = mkDefault "pick";
         }
         (mkIf (!config.ephemeral) {
           LinkJournal = mkDefault "guest";
@@ -500,14 +500,13 @@ in {
           inherit (cfg.${container}) activation;
         in nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
-            mkdir -p /var/lib/machines/${container}/{etc,var}
+            mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
             touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
           '';
 
           partOf = [ "machines.target" ];
           before = [ "machines.target" ];
 
-          #unitConfig.RequiresMountsFor = "/var/lib/machines/${container}";
           serviceConfig = mkMerge [
             {
               # Inherit settings from `systemd-nspawn@.service`.
@@ -538,7 +537,7 @@ in {
                 then "${activation.reloadScript}"
                 else "${pkgs.writeShellScriptBin "activate" ''
                   pid=$(machinectl show ${container} --value --property Leader)
-                  ${pkgs.util-linux}/bin/nsenter -t "$pid" -m -u -i -n -p \
+                  ${pkgs.util-linux}/bin/nsenter -t "$pid" -m -u -U -i -n -p \
                     -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
                 ''}/bin/activate";
             })
