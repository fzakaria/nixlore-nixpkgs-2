From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/lock-kernel-modules: use `udevadm settle`"
Date: Sat, 18 Sep 2021 23:08:41 +0000
Message-ID: <138473.patch.a3da6c8c0a49@nixpkgs.nixlore.dev>
In-Reply-To: <138473@nixpkgs.nixlore.dev>
References: <138473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138473/commits/a3da6c8c0a49cccbffee96971815d8115273c146
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dc34788a25664926a04393d5f20a266c4a884385,
which is reportedly breaking networking on hardened profiles.
---
 .../modules/security/lock-kernel-modules.nix  | 28 ++++++-------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index 3c4cc69e0e3d..fc9e7939d814 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, ... }:
+{ config, lib, ... }:
 
 with lib;
 
@@ -13,7 +13,7 @@ with lib;
       default = false;
       description = ''
         Disable kernel module loading once the system is fully initialised.
-        Module loading is disabled until the next reboot. Problems caused
+        Module loading is disabled until the next reboot.  Problems caused
         by delayed module loading can be fixed by adding the module(s) in
         question to <option>boot.kernelModules</option>.
       '';
@@ -29,30 +29,20 @@ with lib;
             else [ x.fsType ]
         else []) config.system.build.fileSystems;
 
-    systemd.services.disable-kernel-module-loading = {
+    systemd.services.disable-kernel-module-loading = rec {
       description = "Disable kernel module loading";
 
-      wants = [ "systemd-udevd.service" ];
       wantedBy = [ config.systemd.defaultUnit ];
 
-      before = [ config.systemd.defaultUnit ];
-      after =
-        [ "firewall.service"
-          "systemd-modules-load.service"
-        ];
+      after = [ "systemd-udev-settle.service" "firewall.service" "systemd-modules-load.service" ] ++ wantedBy;
 
       unitConfig.ConditionPathIsReadWrite = "/proc/sys/kernel";
 
-      serviceConfig =
-        { Type = "oneshot";
-          RemainAfterExit = true;
-          TimeoutSec = 180;
-        };
-
-      script = ''
-        ${pkgs.udev}/bin/udevadm settle
-        echo -n 1 >/proc/sys/kernel/modules_disabled
-      '';
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = "/bin/sh -c 'echo -n 1 >/proc/sys/kernel/modules_disabled'";
+      };
     };
   };
 }
