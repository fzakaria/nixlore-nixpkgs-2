From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] security.pam.modules: mount -> pam_mount
Date: Sun, 29 Nov 2020 05:05:57 +0000
Message-ID: <105319.patch.280c3c5b397f@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/280c3c5b397f8012ac943356c750623de279dc48
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../modules/security/pam/modules/default.nix  |   2 +-
 nixos/modules/security/pam/modules/mount.nix  | 102 ------------------
 .../security/pam/modules/pam_mount.nix        | 102 ++++++++++++++++++
 3 files changed, 103 insertions(+), 103 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/mount.nix
 create mode 100644 nixos/modules/security/pam/modules/pam_mount.nix

diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 3fb3672fb652..1bbcef22b988 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -187,10 +187,10 @@ in
     ./limits.nix
     ./make-home-dir.nix
     ./motd.nix
-    ./mount.nix
     ./oath.nix
     ./otpw.nix
     ./p11.nix
+    ./pam_mount.nix
     ./ssh-agent.nix
     ./u2f.nix
     ./unix.nix
diff --git a/nixos/modules/security/pam/modules/mount.nix b/nixos/modules/security/pam/modules/mount.nix
deleted file mode 100644
index c69805cf8643..000000000000
--- a/nixos/modules/security/pam/modules/mount.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{ config, pkgs, lib, ... }:
-
-with lib;
-
-let
-  pamCfg = config.security.pam;
-  cfg = pamCfg.modules.mount;
-
-  anyEnable = any (attrByPath [ "modules" "mount" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
-    enable = mkOption {
-      type = types.bool;
-      default = if global then false else cfg.enable;
-      description = ''
-        Enable PAM mount system to mount fileystems on user login.
-      '';
-    };
-
-    extraVolumes = mkOption {
-      type = types.listOf types.str;
-      default = if global then [] else cfg.extraVolumes;
-      description = ''
-        List of volume definitions for pam_mount.
-        For more information, visit <link
-        xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
-      '';
-    };
-  };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              # Extra volumes can only be defined globally
-              modules.mount = removeAttrs (moduleOptions false) [ "extraVolumes" ];
-            };
-
-            config = mkIf config.modules.mount.enable {
-              auth.mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 23000;
-              };
-
-              password.mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 3000;
-              };
-
-              session.mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 6000;
-              };
-            };
-          })
-        );
-      };
-
-      modules.mount = moduleOptions true;
-    };
-  };
-
-  config = mkIf (cfg.enable || anyEnable) {
-    environment.systemPackages = [ pkgs.pam_mount ];
-    environment.etc."security/pam_mount.conf.xml" = {
-      source =
-        let
-          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null) config.users.users;
-          userVolumeEntry = user: "<volume user=\"${user.name}\" path=\"${user.cryptHomeLuks}\" mountpoint=\"${user.home}\" />\n";
-        in
-        pkgs.writeText "pam_mount.conf.xml" ''
-          <?xml version="1.0" encoding="utf-8" ?>
-          <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
-          <!-- auto generated from Nixos: modules/config/users-groups.nix -->
-          <pam_mount>
-          <debug enable="0" />
-
-          <!-- if activated, requires ofl from hxtools to be present -->
-          <logout wait="0" hup="no" term="no" kill="no" />
-          <!-- set PATH variable for pam_mount module -->
-          <path>${pkgs.utillinux}/bin</path>
-          <!-- create mount point if not present -->
-          <mkmountpoint enable="1" remove="true" />
-
-          <!-- specify the binaries to be called -->
-          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
-          <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
-          <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
-
-          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
-          ${concatStringsSep "\n" cfg.extraVolumes}
-          </pam_mount>
-        '';
-    };
-  };
-}
diff --git a/nixos/modules/security/pam/modules/pam_mount.nix b/nixos/modules/security/pam/modules/pam_mount.nix
new file mode 100644
index 000000000000..a11cc78af4db
--- /dev/null
+++ b/nixos/modules/security/pam/modules/pam_mount.nix
@@ -0,0 +1,102 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.pam_mount;
+
+  anyEnable = any (attrByPath [ "modules" "pam_mount" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.enable;
+      description = ''
+        Enable PAM mount system to mount fileystems on user login.
+      '';
+    };
+
+    extraVolumes = mkOption {
+      type = types.listOf types.str;
+      default = if global then [] else cfg.extraVolumes;
+      description = ''
+        List of volume definitions for pam_mount.
+        For more information, visit <link
+        xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              # Extra volumes can only be defined globally
+              modules.pam_mount = removeAttrs (moduleOptions false) [ "extraVolumes" ];
+            };
+
+            config = mkIf config.modules.pam_mount.enable {
+              auth.pam_mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 23000;
+              };
+
+              password.pam_mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 3000;
+              };
+
+              session.pam_mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 6000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.pam_mount = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.pam_mount ];
+    environment.etc."security/pam_mount.conf.xml" = {
+      source =
+        let
+          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null) config.users.users;
+          userVolumeEntry = user: "<volume user=\"${user.name}\" path=\"${user.cryptHomeLuks}\" mountpoint=\"${user.home}\" />\n";
+        in
+        pkgs.writeText "pam_mount.conf.xml" ''
+          <?xml version="1.0" encoding="utf-8" ?>
+          <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
+          <!-- auto generated from Nixos: modules/config/users-groups.nix -->
+          <pam_mount>
+          <debug enable="0" />
+
+          <!-- if activated, requires ofl from hxtools to be present -->
+          <logout wait="0" hup="no" term="no" kill="no" />
+          <!-- set PATH variable for pam_mount module -->
+          <path>${pkgs.utillinux}/bin</path>
+          <!-- create mount point if not present -->
+          <mkmountpoint enable="1" remove="true" />
+
+          <!-- specify the binaries to be called -->
+          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
+          <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
+          <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
+
+          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
+          ${concatStringsSep "\n" cfg.extraVolumes}
+          </pam_mount>
+        '';
+    };
+  };
+}
