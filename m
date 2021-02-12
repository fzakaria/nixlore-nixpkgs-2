From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dbus: support dbus-broker
Date: Fri, 12 Feb 2021 10:29:05 +0000
Message-ID: <112879.patch.1774d83af6bd@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879/commits/1774d83af6bda802ab4a14d0ab9126a72f776801
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/avahi-daemon.nix      |   2 +-
 nixos/modules/services/networking/wicd.nix    |   2 +-
 nixos/modules/services/system/dbus.nix        | 161 ++++++++++++------
 .../services/x11/display-managers/lightdm.nix |   2 +-
 nixos/modules/system/boot/systemd.nix         |   2 +-
 5 files changed, 116 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 0b7d5575c11f..ca037b63fefa 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -278,7 +278,7 @@ in
       };
     };
 
-    services.dbus.enable = true;
+    services.dbus.enable = mkDefault true;
     services.dbus.packages = [ pkgs.avahi ];
 
     networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 5353 ];
diff --git a/nixos/modules/services/networking/wicd.nix b/nixos/modules/services/networking/wicd.nix
index aa10a50f876a..85b2a2fece6d 100644
--- a/nixos/modules/services/networking/wicd.nix
+++ b/nixos/modules/services/networking/wicd.nix
@@ -34,7 +34,7 @@ with lib;
       script = "${pkgs.wicd}/sbin/wicd -f";
     };
 
-    services.dbus.enable = true;
+    services.dbus.enable = mkDefault true;
     services.dbus.packages = [pkgs.wicd];
   };
 }
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index d4cacb85694b..2fe006181675 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -8,6 +8,8 @@ let
 
   cfg = config.services.dbus;
 
+  brokerCfg = config.services.dbus-broker;
+
   homeDir = "/run/dbus";
 
   configDir = pkgs.makeDBusConf {
@@ -23,6 +25,17 @@ in
 
   options = {
 
+    services.dbus-broker.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable dbus-broker, implementation of a message bus
+        as defined by the D-Bus specification. Its aim is to provide high
+        performance and reliability, while keeping compatibility to the D-Bus
+        reference implementation. You must disable services.dbus.enable to use this.
+      '';
+    };
+
     services.dbus = {
 
       enable = mkOption {
@@ -79,61 +92,111 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    warnings = optional (cfg.socketActivated != null) (
-      let
-        files = showFiles options.services.dbus.socketActivated.files;
-      in
-        "The option 'services.dbus.socketActivated' in ${files} no longer has"
-        + " any effect and can be safely removed: the user D-Bus session is"
-        + " now always socket activated."
-    );
-
-    environment.systemPackages = [ pkgs.dbus.daemon pkgs.dbus ];
-
-    environment.etc."dbus-1".source = configDir;
-
-    users.users.messagebus = {
-      uid = config.ids.uids.messagebus;
-      description = "D-Bus system message bus daemon user";
-      home = homeDir;
-      group = "messagebus";
-    };
-
-    users.groups.messagebus.gid = config.ids.gids.messagebus;
+  config = mkMerge [
+    # You still need the dbus reference implementation installed to use dbus-broker
+    (mkIf (cfg.enable || brokerCfg.enable) {
+      warnings = optional (cfg.socketActivated != null) (
+        let
+          files = showFiles options.services.dbus.socketActivated.files;
+        in
+          "The option 'services.dbus.socketActivated' in ${files} no longer has"
+          + " any effect and can be safely removed: the user D-Bus session is"
+          + " now always socket activated."
+      );
+
+      assertions = [
+        { assertion = brokerCfg.enable -> !cfg.enable;
+          message = ''
+            You cannot use services.dbus.enable with services.dbus-broker.enable. Please disable DBus.
+          '';
+        }
+      ];
+
+      environment.etc."dbus-1".source = configDir;
+
+      users.users.messagebus = {
+        uid = config.ids.uids.messagebus;
+        description = "D-Bus system message bus daemon user";
+        home = homeDir;
+        group = "messagebus";
+      };
 
-    systemd.packages = [ pkgs.dbus.daemon ];
+      users.groups.messagebus.gid = config.ids.gids.messagebus;
 
-    security.wrappers.dbus-daemon-launch-helper = {
-      source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
-      owner = "root";
-      group = "messagebus";
-      setuid = true;
-      setgid = false;
-      permissions = "u+rx,g+rx,o-rx";
-    };
+      systemd.packages = [
+        pkgs.dbus.daemon
+      ];
 
-    services.dbus.packages = [
-      pkgs.dbus.out
-      config.system.path
-    ];
+      services.dbus.packages = [
+        pkgs.dbus.out
+        config.system.path
+      ];
 
-    systemd.services.dbus = {
-      # Don't restart dbus-daemon. Bad things tend to happen if we do.
-      reloadIfChanged = true;
-      restartTriggers = [ configDir ];
-      environment = { LD_LIBRARY_PATH = config.system.nssModules.path; };
-    };
-
-    systemd.user = {
-      services.dbus = {
+      systemd.services.dbus = {
         # Don't restart dbus-daemon. Bad things tend to happen if we do.
         reloadIfChanged = true;
-        restartTriggers = [ configDir ];
+        restartTriggers = [
+          configDir
+        ];
+        environment = {
+          LD_LIBRARY_PATH = config.system.nssModules.path;
+        };
       };
-      sockets.dbus.wantedBy = [ "sockets.target" ];
-    };
 
-    environment.pathsToLink = [ "/etc/dbus-1" "/share/dbus-1" ];
-  };
+      systemd.user = {
+        services.dbus = {
+          # Don't restart dbus-daemon. Bad things tend to happen if we do.
+          reloadIfChanged = true;
+          restartTriggers = [
+            configDir
+          ];
+        };
+        sockets.dbus.wantedBy = [
+          "sockets.target"
+        ];
+      };
+
+      environment.pathsToLink = [
+        "/etc/dbus-1"
+        "/share/dbus-1"
+      ];
+    })
+
+    (mkIf cfg.enable {
+      environment.systemPackages = [
+        pkgs.dbus
+        pkgs.dbus.daemon
+      ];
+
+      security.wrappers.dbus-daemon-launch-helper = {
+        source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
+        owner = "root";
+        group = "messagebus";
+        setuid = true;
+        setgid = false;
+        permissions = "u+rx,g+rx,o-rx";
+      };
+    })
+
+    (mkIf brokerCfg.enable {
+      environment.systemPackages = [
+        pkgs.dbus-broker
+      ];
+
+      systemd.packages = [
+        pkgs.dbus-broker
+      ];
+
+      # NixOS Systemd Module doesn't respect 'Install'
+      # https://github.com/NixOS/nixpkgs/issues/108643
+      systemd.services.dbus-broker.aliases = [
+        "dbus.service"
+      ];
+
+      systemd.user.services.dbus-broker.aliases = [
+        "dbus.service"
+      ];
+    })
+
+  ];
 }
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 2dafee9e36e3..3021d43a799d 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -258,7 +258,7 @@ in
     environment.etc."lightdm/lightdm.conf".source = lightdmConf;
     environment.etc."lightdm/users.conf".source = usersConf;
 
-    services.dbus.enable = true;
+    services.dbus.enable = mkDefault true;
     services.dbus.packages = [ lightdm ];
 
     # lightdm uses the accounts daemon to remember language/window-manager per user
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6b672c7b2eb4..e4e58bdb94e8 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1046,7 +1046,7 @@ in
       "systemd/system-shutdown" = { source = hooks "shutdown" cfg.shutdown; };
     });
 
-    services.dbus.enable = true;
+    services.dbus.enable = mkDefault true;
 
     users.users.systemd-network.uid = config.ids.uids.systemd-network;
     users.groups.systemd-network.gid = config.ids.gids.systemd-network;
