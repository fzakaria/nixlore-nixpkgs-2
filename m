From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dtlogin: init
Date: Mon, 16 Nov 2020 15:55:25 +0000
Message-ID: <103975.patch.e05fdaca322a@nixpkgs.nixlore.dev>
In-Reply-To: <103975@nixpkgs.nixlore.dev>
References: <103975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103975/commits/e05fdaca322ae2e24ed5f71e95a90735e25419d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/desktop-managers/cde.nix     |  1 +
 .../services/x11/display-managers/dtlogin.nix | 47 +++++++++++++++++++
 nixos/modules/services/x11/xserver.nix        |  3 +-
 4 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/display-managers/dtlogin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a38fa317305..146a6d019fcd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -921,6 +921,7 @@
   ./services/x11/unclutter-xfixes.nix
   ./services/x11/desktop-managers/default.nix
   ./services/x11/display-managers/default.nix
+  ./services/x11/display-managers/dtlogin.nix
   ./services/x11/display-managers/gdm.nix
   ./services/x11/display-managers/lightdm.nix
   ./services/x11/display-managers/sddm.nix
diff --git a/nixos/modules/services/x11/desktop-managers/cde.nix b/nixos/modules/services/x11/desktop-managers/cde.nix
index 2d9504fb5f1e..4563f845572c 100644
--- a/nixos/modules/services/x11/desktop-managers/cde.nix
+++ b/nixos/modules/services/x11/desktop-managers/cde.nix
@@ -60,6 +60,7 @@ in {
       chmod a+w+t /var/dt/{tmp,appconfig/appmanager}
     '';
 
+    services.xserver.displayManager.dtlogin.enable = mkDefault true;
     services.xserver.desktopManager.session = [
     { name = "CDE";
       start = ''
diff --git a/nixos/modules/services/x11/display-managers/dtlogin.nix b/nixos/modules/services/x11/display-managers/dtlogin.nix
new file mode 100644
index 000000000000..137e375cd4dc
--- /dev/null
+++ b/nixos/modules/services/x11/display-managers/dtlogin.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  xcfg = config.services.xserver;
+  dmcfg = xcfg.displayManager;
+  xEnv = config.systemd.services.display-manager.environment;
+  cfg = dmcfg.dtlogin;
+
+  xserverWrapper = pkgs.writeScript "xserver-wrapper"
+    ''
+      #! ${pkgs.bash}/bin/bash
+      ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
+
+      display=$(echo "$@" | xargs -n 1 | grep -P ^:\\d\$ | head -n 1 | sed s/^://)
+      if [ -z "$display" ]
+      then additionalArgs=":0 -logfile /var/log/X.0.log"
+      else additionalArgs="-logfile /var/log/X.$display.log"
+      fi
+
+      exec ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} $additionalArgs "$@"
+    '';
+in
+{
+  options = {
+    services.xserver.displayManager.dtlogin = {
+      enable = mkEnableOption "dtlogin";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      { assertion = config.services.xserver.desktopManager.cde.enable;
+        message = ''
+          dtlogin is meant to be used with 'services.xserver.desktopManager.cde'
+        '';
+      }
+    ];
+
+    services.xserver.displayManager.job.execCmd = ''
+      exec ${pkgs.cdesktopenv}/opt/dt/bin/dtlogin -server ":0 Local local_uid@none root ${xserverWrapper}" -udpPort 0
+    '';
+  };
+
+  meta.maintainers = [ maintainers.gnidorah ];
+}
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 9e971671c474..04f5cc79329e 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -565,7 +565,8 @@ in
 
     services.xserver.displayManager.lightdm.enable =
       let dmconf = cfg.displayManager;
-          default = !(dmconf.gdm.enable
+          default = !(dmconf.dtlogin.enable
+                    || dmconf.gdm.enable
                     || dmconf.sddm.enable
                     || dmconf.xpra.enable );
       in mkIf (default) true;
