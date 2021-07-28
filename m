From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing: clean up option descriptions
Date: Wed, 28 Jul 2021 09:29:32 +0000
Message-ID: <131794.patch.f114215b14ae@nixpkgs.nixlore.dev>
In-Reply-To: <131794@nixpkgs.nixlore.dev>
References: <131794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131794/commits/f114215b14aec65a43fb5f4c268d4f3c7730fb6a
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix | 213 ++++++++++--------
 1 file changed, 114 insertions(+), 99 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index ae81b786d038..63b249df735e 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -5,6 +5,7 @@ with lib;
 let
   cfg = config.services.syncthing;
   defaultUser = "syncthing";
+  defaultGroup = defaultUser;
 
   devices = mapAttrsToList (name: device: {
     deviceID = device.id;
@@ -68,18 +69,15 @@ in {
   options = {
     services.syncthing = {
 
-      enable = mkEnableOption ''
-        Syncthing - the self-hosted open-source alternative
-        to Dropbox and Bittorrent Sync. Initial interface will be
-        available on http://127.0.0.1:8384/.
-      '';
+      enable = mkEnableOption
+        "Syncthing, a self-hosted open-source alternative to Dropbox and Bittorrent Sync";
 
       cert = mkOption {
         type = types.nullOr types.str;
         default = null;
         description = ''
-          Path to users cert.pem file, will be copied into Syncthing's
-          <literal>configDir</literal>
+          Path to the <literal>cert.pem</literal> file, which will be copied into Syncthing's
+          <link linkend="opt-services.syncthing.configDir">configDir</link>.
         '';
       };
 
@@ -87,8 +85,8 @@ in {
         type = types.nullOr types.str;
         default = null;
         description = ''
-          Path to users key.pem file, will be copied into Syncthing's
-          <literal>configDir</literal>
+          Path to the <literal>key.pem</literal> file, which will be copied into Syncthing's
+          <link linkend="opt-services.syncthing.configDir">configDir</link>.
         '';
       };
 
@@ -97,9 +95,9 @@ in {
         default = true;
         description = ''
           Whether to delete the devices which are not configured via the
-          <literal>devices</literal> option.
-          If set to false, devices added via the webinterface will
-          persist but will have to be deleted manually.
+          <link linkend="opt-services.syncthing.devices">devices</link> option.
+          If set to <literal>false</literal>, devices added via the web
+          interface will persist and will have to be deleted manually.
         '';
       };
 
@@ -107,6 +105,10 @@ in {
         default = {};
         description = ''
           Peers/devices which Syncthing should communicate with.
+
+          Note that you can still add devices manually, but those changes
+          will be reverted on restart if <link linkend="opt-services.syncthing.overrideDevices">overrideDevices</link>
+          is enabled.
         '';
         example = {
           bigbox = {
@@ -121,7 +123,7 @@ in {
               type = types.str;
               default = name;
               description = ''
-                Name of the device
+                The name of the device.
               '';
             };
 
@@ -130,15 +132,14 @@ in {
               default = [];
               description = ''
                 The addresses used to connect to the device.
-                If this is let empty, dynamic configuration is attempted
+                If this is left empty, dynamic configuration is attempted.
               '';
             };
 
             id = mkOption {
               type = types.str;
               description = ''
-                The id of the other peer, this is mandatory. It's documented at
-                https://docs.syncthing.net/dev/device-ids.html
+                The device ID. See <link xlink:href="https://docs.syncthing.net/dev/device-ids.html"/>.
               '';
             };
 
@@ -146,8 +147,9 @@ in {
               type = types.bool;
               default = false;
               description = ''
-                If the device should act as an introducer and be allowed
+                Whether the device should act as an introducer and be allowed
                 to add folders on this computer.
+                See <link xlink:href="https://docs.syncthing.net/users/introducer.html"/>.
               '';
             };
 
@@ -160,9 +162,9 @@ in {
         default = true;
         description = ''
           Whether to delete the folders which are not configured via the
-          <literal>folders</literal> option.
-          If set to false, folders added via the webinterface will persist
-          but will have to be deleted manually.
+          <link linkend="opt-services.syncthing.folders">folders</link> option.
+          If set to <literal>false</literal>, folders added via the web
+          interface will persist and will have to be deleted manually.
         '';
       };
 
@@ -170,6 +172,10 @@ in {
         default = {};
         description = ''
           Folders which should be shared by Syncthing.
+
+          Note that you can still add devices manually, but those changes
+          will be reverted on restart if <link linkend="opt-services.syncthing.overrideDevices">overrideDevices</link>
+          is enabled.
         '';
         example = literalExample ''
           {
@@ -186,7 +192,7 @@ in {
               type = types.bool;
               default = true;
               description = ''
-                share this folder.
+                Whether to share this folder.
                 This option is useful when you want to define all folders
                 in one place, but not every machine should share all folders.
               '';
@@ -204,7 +210,7 @@ in {
               type = types.str;
               default = name;
               description = ''
-                The id of the folder. Must be the same on all devices.
+                The ID of the folder. Must be the same on all devices.
               '';
             };
 
@@ -220,8 +226,8 @@ in {
               type = types.listOf types.str;
               default = [];
               description = ''
-                The devices this folder should be shared with. Must be defined
-                in the <literal>devices</literal> attribute.
+                The devices this folder should be shared with. Each device must
+                be defined in the <link linkend="opt-services.syncthing.devices">devices</link> option.
               '';
             };
 
@@ -230,56 +236,59 @@ in {
               description = ''
                 How to keep changed/deleted files with Syncthing.
                 There are 4 different types of versioning with different parameters.
-                See https://docs.syncthing.net/users/versioning.html
+                See <link xlink:href="https://docs.syncthing.net/users/versioning.html"/>.
               '';
-              example = [
-                {
-                  versioning = {
-                    type = "simple";
-                    params.keep = "10";
-                  };
-                }
-                {
-                  versioning = {
-                    type = "trashcan";
-                    params.cleanoutDays = "1000";
-                  };
-                }
-                {
-                  versioning = {
-                    type = "staggered";
-                    params = {
-                      cleanInterval = "3600";
-                      maxAge = "31536000";
-                      versionsPath = "/syncthing/backup";
+              example = literalExample ''
+                [
+                  {
+                    versioning = {
+                      type = "simple";
+                      params.keep = "10";
                     };
-                  };
-                }
-                {
-                  versioning = {
-                    type = "external";
-                    params.versionsPath = pkgs.writers.writeBash "backup" ''
-                      folderpath="$1"
-                      filepath="$2"
-                      rm -rf "$folderpath/$filepath"
-                    '';
-                  };
-                }
-              ];
+                  }
+                  {
+                    versioning = {
+                      type = "trashcan";
+                      params.cleanoutDays = "1000";
+                    };
+                  }
+                  {
+                    versioning = {
+                      type = "staggered";
+                      params = {
+                        cleanInterval = "3600";
+                        maxAge = "31536000";
+                        versionsPath = "/syncthing/backup";
+                      };
+                    };
+                  }
+                  {
+                    versioning = {
+                      type = "external";
+                      params.versionsPath = pkgs.writers.writeBash "backup" '''
+                        folderpath="$1"
+                        filepath="$2"
+                        rm -rf "$folderpath/$filepath"
+                      ''';
+                    };
+                  }
+                ]
+              '';
               type = with types; nullOr (submodule {
                 options = {
                   type = mkOption {
                     type = enum [ "external" "simple" "staggered" "trashcan" ];
                     description = ''
-                      Type of versioning.
-                      See https://docs.syncthing.net/users/versioning.html
+                      The type of versioning.
+                      See <link xlink:href="https://docs.syncthing.net/users/versioning.html"/>.
                     '';
                   };
                   params = mkOption {
                     type = attrsOf (either str path);
                     description = ''
-                      Parameters for versioning. Structure depends on versioning.type.
-                      See https://docs.syncthing.net/users/versioning.html
+                      The parameters for versioning. Structure depends on
+                      <link linkend="opt-services.syncthing.folders._name_.versioning.type">versioning.type</link>.
+                      See <link xlink:href="https://docs.syncthing.net/users/versioning.html"/>.
                     '';
                   };
                 };
@@ -290,7 +299,7 @@ in {
               type = types.int;
               default = 3600;
               description = ''
-                How often the folders should be rescaned for changes.
+                How often the folder should be rescanned for changes.
               '';
             };
 
@@ -298,8 +307,8 @@ in {
               type = types.enum [ "sendreceive" "sendonly" "receiveonly" ];
               default = "sendreceive";
               description = ''
-                Whether to send only changes from this folder, only receive them
-                or propagate both.
+                Whether to only send changes for this folder, only receive them
+                or both.
               '';
             };
 
@@ -323,7 +332,7 @@ in {
               type = types.bool;
               default = true;
               description = ''
-                Whether to propagate permission changes.
+                Whether to ignore permission changes.
               '';
             };
 
@@ -331,9 +340,8 @@ in {
               type = types.bool;
               default = false;
               description = ''
-                Whether to delete files in destination. See <link
-                xlink:href="https://docs.syncthing.net/advanced/folder-ignoredelete.html">
-                upstream's docs</link>.
+                Whether to skip deleting files that are deleted by peers.
+                See <link xlink:href="https://docs.syncthing.net/advanced/folder-ignoredelete.html"/>.
               '';
             };
           };
@@ -345,6 +353,7 @@ in {
         default = {};
         description = ''
           Extra configuration options for Syncthing.
+          See <link xlink:href="https://docs.syncthing.net/users/config.html"/>.
         '';
         example = {
           options.localAnnounceEnabled = false;
@@ -356,31 +365,35 @@ in {
         type = types.str;
         default = "127.0.0.1:8384";
         description = ''
-          Address to serve the GUI.
+          The address to serve the web interface at.
         '';
       };
 
       systemService = mkOption {
         type = types.bool;
         default = true;
-        description = "Auto launch Syncthing as a system service.";
+        description = ''
+          Whether to auto-launch Syncthing as a system service.
+        '';
       };
 
       user = mkOption {
         type = types.str;
         default = defaultUser;
+        example = "yourUser";
         description = ''
-          Syncthing will be run under this user (user will be created if it doesn't exist.
-          This can be your user name).
+          The user to run Syncthing as.
+          By default, a user named <literal>${defaultUser}</literal> will be created.
         '';
       };
 
       group = mkOption {
         type = types.str;
-        default = defaultUser;
+        default = defaultGroup;
+        example = "yourGroup";
         description = ''
-          Syncthing will be run under this group (group will not be created if it doesn't exist.
-          This can be your user name).
+          The group to run Syncthing under.
+          By default, a group named <literal>${defaultGroup}</literal> will be created.
         '';
       };
 
@@ -389,52 +402,54 @@ in {
         default = null;
         example = "socks5://address.com:1234";
         description = ''
-          Overwrites all_proxy environment variable for the Syncthing process to
-          the given value. This is normaly used to let relay client connect
-          through SOCKS5 proxy server.
+          Overwrites the all_proxy environment variable for the Syncthing process to
+          the given value. This is normally used to let Syncthing connect
+          through a SOCKS5 proxy server.
+          See <link xlink:href="https://docs.syncthing.net/users/proxying.html"/>.
         '';
       };
 
       dataDir = mkOption {
         type = types.path;
         default = "/var/lib/syncthing";
+        example = "/home/yourUser";
         description = ''
-          Path where synced directories will exist.
+          The path where synchronised directories will exist.
         '';
       };
 
-      configDir = mkOption {
+      configDir = let
+        cond = versionAtLeast config.system.stateVersion "19.03";
+      in mkOption {
         type = types.path;
         description = ''
-          Path where the settings and keys will exist.
+          The path where the settings and keys will exist.
         '';
-        default =
-          let
-            nixos = config.system.stateVersion;
-            cond  = versionAtLeast nixos "19.03";
-          in cfg.dataDir + (optionalString cond "/.config/syncthing");
+        default = cfg.dataDir + (optionalString cond "/.config/syncthing");
+        defaultText = literalExample "dataDir${optionalString cond " + \"/.config/syncthing\""}";
       };
 
       openDefaultPorts = mkOption {
         type = types.bool;
         default = false;
-        example = literalExample "true";
+        example = true;
         description = ''
-          Open the default ports in the firewall:
-            - TCP 22000 for transfers
-            - UDP 21027 for discovery
-          If multiple users are running Syncthing on this machine, you will need to manually open a set of ports for each instance and leave this disabled.
-          Alternatively, if are running only a single instance on this machine using the default ports, enable this.
+          Whether to open the default ports in the firewall: TCP 22000 for transfers
+          and UDP 21027 for discovery.
+
+          If multiple users are running Syncthing on this machine, you will need
+          to manually open a set of ports for each instance and leave this disabled.
+          Alternatively, if you are running only a single instance on this machine
+          using the default ports, enable this.
         '';
       };
 
       package = mkOption {
         type = types.package;
         default = pkgs.syncthing;
-        defaultText = "pkgs.syncthing";
-        example = literalExample "pkgs.syncthing";
+        defaultText = literalExample "pkgs.syncthing";
         description = ''
-          Syncthing package to use.
+          The Syncthing package to use.
         '';
       };
     };
@@ -443,7 +458,7 @@ in {
   imports = [
     (mkRemovedOptionModule [ "services" "syncthing" "useInotify" ] ''
       This option was removed because Syncthing now has the inotify functionality included under the name "fswatcher".
-      It can be enabled on a per-folder basis through the webinterface.
+      It can be enabled on a per-folder basis through the web interface.
     '')
   ] ++ map (o:
     mkRenamedOptionModule [ "services" "syncthing" "declarative" o ] [ "services" "syncthing" o ]
@@ -470,8 +485,8 @@ in {
         };
     };
 
-    users.groups = mkIf (cfg.systemService && cfg.group == defaultUser) {
-      ${defaultUser}.gid =
+    users.groups = mkIf (cfg.systemService && cfg.group == defaultGroup) {
+      ${defaultGroup}.gid =
         config.ids.gids.syncthing;
     };
 
