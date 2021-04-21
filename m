From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] systemd: Use systemd-makefs and growfs
Date: Wed, 21 Apr 2021 01:45:16 +0000
Message-ID: <120015.patch.5c50976ec485@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/5c50976ec48556585625c2d2fe92bde4eeb96966
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 61 +++++++++++++----------------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index e468cb880039..a34634b15490 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -124,7 +124,10 @@ let
         else if config.fsType == "reiserfs" then "-q"
         else null;
     in {
-      options = mkIf config.autoResize [ "x-nixos.autoresize" ];
+      options = mkMerge [
+        (mkIf config.autoResize [ "x-systemd.growfs" ])
+        (mkIf config.autoFormat [ "x-systemd.makefs" ])
+      ];
       formatOptions = mkIf (defaultFormatOptions != null) (mkDefault defaultFormatOptions);
     };
 
@@ -272,39 +275,6 @@ in
         wants = [ "local-fs.target" "remote-fs.target" ];
       };
 
-    # Emit systemd services to format requested filesystems.
-    systemd.services =
-      let
-
-        formatDevice = fs:
-          let
-            mountPoint' = "${escapeSystemdPath fs.mountPoint}.mount";
-            device'  = escapeSystemdPath fs.device;
-            device'' = "${device'}.device";
-          in nameValuePair "mkfs-${device'}"
-          { description = "Initialisation of Filesystem ${fs.device}";
-            wantedBy = [ mountPoint' ];
-            before = [ mountPoint' "systemd-fsck@${device'}.service" ];
-            requires = [ device'' ];
-            after = [ device'' ];
-            path = [ pkgs.util-linux ] ++ config.system.fsPackages;
-            script =
-              ''
-                if ! [ -e "${fs.device}" ]; then exit 1; fi
-                # FIXME: this is scary.  The test could be more robust.
-                type=$(blkid -p -s TYPE -o value "${fs.device}" || true)
-                if [ -z "$type" ]; then
-                  echo "creating ${fs.fsType} filesystem on ${fs.device}..."
-                  mkfs.${fs.fsType} ${fs.formatOptions} "${fs.device}"
-                fi
-              '';
-            unitConfig.RequiresMountsFor = [ "${dirOf fs.device}" ];
-            unitConfig.DefaultDependencies = false; # needed to prevent a cycle
-            serviceConfig.Type = "oneshot";
-          };
-
-      in listToAttrs (map formatDevice (filter (fs: fs.autoFormat) fileSystems));
-
     systemd.tmpfiles.rules = [
       "d /run/keys 0750 root ${toString config.ids.gids.keys}"
       "z /run/keys 0750 root ${toString config.ids.gids.keys}"
@@ -327,6 +297,29 @@ in
       "/sys" = { fsType = "sysfs"; options = [ "nosuid" "noexec" "nodev" ]; };
     };
 
+    # systemd-fstab-generator creates systemd-makefs@dev-foo.service
+    # units in /run, which takes precedent over
+    # /etc/systemd/system/systemd-makefs@.service. In order to force
+    # NixOS to put this PATH config into a drop-in in
+    # /etc/systemd/system/systemd-makefs@.service.d, add a package
+    # with a dummy unit. Drop-ins are applied over /run unit files,
+    # unlike unit files in /etc
+    systemd.services."systemd-makefs@".path = config.system.fsPackages;
+    systemd.packages = [(pkgs.runCommand "systemd-makefs" {} ''
+      mkdir -p $out/lib/systemd/system
+      ln -s /dev/null $out/lib/systemd/system/systemd-makefs@.service
+    '')];
+    # Support systemd-makefs in initrd as well. Without
+    # IgnoreOnIsolate, the Requires dependency between sysroot.mount
+    # and systemd-makefs@dev-vda.service causes the file system to be
+    # unmounted when the service is stopped by the isolate command.
+    boot.initrd.unitOverrides."systemd-makefs@.service".mke2fs = pkgs.writeText "mke2fs.conf" ''
+      [Unit]
+      IgnoreOnIsolate=yes
+      [Service]
+      Environment=PATH=${lib.concatMapStringsSep ":" (p: "${lib.getBin p}/bin") config.system.fsPackages}
+    '';
+    boot.initrd.objects = map (p: { object = "${lib.getBin p}/bin"; executable = true; }) config.system.fsPackages;
   };
 
 }
