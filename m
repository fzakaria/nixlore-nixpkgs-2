From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kmscon: sync package changes
Date: Mon, 30 Nov 2026 05:24:19 +0000
Message-ID: <595389.patch.c2da7eb101a0@nixpkgs.nixlore.dev>
In-Reply-To: <595389@nixpkgs.nixlore.dev>
References: <595389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595389/commits/c2da7eb101a030088a343d2599944d31884e5945
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 167 +++++++++++++------------
 nixos/tests/kmscon.nix                 |  15 +--
 2 files changed, 89 insertions(+), 93 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index fc3361e308e8..2085836bd35d 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -18,16 +18,8 @@ let
 
   gettyCfg = config.services.getty;
 
-  configDir = pkgs.writeTextFile {
-    name = "kmscon-config";
-    destination = "/kmscon.conf";
-    text =
-      let
-        mkKeyValue =
-          k: v: if lib.isBool v then (lib.optionalString (!v) "no-") + k else "${k}=${toString v}";
-      in
-      lib.generators.toKeyValue { inherit mkKeyValue; } (lib.filterAttrs (_: v: v != null) cfg.config);
-  };
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "kmscon.toml" cfg.settings;
 
   baseLoginOptions = "-p";
 
@@ -63,17 +55,27 @@ in
       `services.kmscon.fonts` is removed.
 
       Add your font to `fonts.packages` and configure it with
-      `services.kmscon.config.font-name` instead.
+      `services.kmscon.settings.font.name` instead.
     '')
     (lib.mkRemovedOptionModule [ "services" "kmscon" "extraConfig" ] ''
       `services.kmscon.extraConfig` is removed.
 
-      Add your configurations to the new `services.kmscon.config` instead.
+      Add your configurations to `services.kmscon.settings` instead.
+    '')
+    (lib.mkRemovedOptionModule [ "services" "kmscon" "config" ] ''
+      `services.kmscon.config` is removed.
+
+      kmscon moved to a grouped TOML configuration format.
+      See {manpage}`kmscon.toml(5)` for available options.
+      Add your configurations to `services.kmscon.settings` instead.
     '')
-    (lib.mkRenamedOptionModule [ "services" "kmscon" "term" ] [ "services" "kmscon" "config" "term" ])
+    (lib.mkRenamedOptionModule
+      [ "services" "kmscon" "term" ]
+      [ "services" "kmscon" "settings" "terminal" "term" ]
+    )
     (lib.mkRenamedOptionModule
       [ "services" "kmscon" "hwRender" ]
-      [ "services" "kmscon" "config" "hwaccel" ]
+      [ "services" "kmscon" "settings" "video" "hwaccel" ]
     )
   ];
 
@@ -94,22 +96,15 @@ in
         If enabled, configurations under `services.xserver.xkb` will be injected into kmscon's configuration
       '';
 
-      config = mkOption {
+      settings = mkOption {
         description = ''
-          Configuration for kmscon. See {manpage}`kmscon.conf(5)`
+          Configuration for kmscon. See {manpage}`kmscon.toml(5)`
           for available options.
         '';
         default = { };
         type = types.submodule {
-          freeformType =
-            with types;
-            attrsOf (oneOf [
-              bool
-              int
-              str
-            ]);
+          freeformType = settingsFormat.type;
           options = {
-            hwaccel = mkEnableOption "use hardware acceleration for rendering";
             libseat = mkEnableOption "use libseat for seat management";
           };
         };
@@ -130,46 +125,40 @@ in
         assertion = gettyCfg.loginOptions == null;
         message = "services.getty.loginOptions is not supported when services.kmscon is enabled.";
       }
-      {
-        assertion = (cfg.config ? font-name) -> config.fonts.fontconfig.enable;
-        message = "Font configuration for kmscon requires fontconfig to be enabled.";
-      }
-      {
-        assertion = cfg.config.hwaccel -> config.hardware.graphics.enable;
-        message = "Hardware acceleration for kmscon requires `hardware.graphics.enable` to be true.";
-      }
     ];
 
-    services.kmscon.config = lib.mkIf cfg.useXkbConfig (
+    fonts.fontconfig.enable = mkIf (cfg.settings ? font && cfg.settings.font ? name) true;
+    hardware.graphics.enable = mkIf (
+      cfg.settings ? video && cfg.settings.video ? hwaccel && cfg.settings.video.hwaccel
+    ) true;
+
+    services.kmscon.settings.keyboard = lib.mkIf cfg.useXkbConfig (
       lib.mapAttrs (_: lib.mkDefault) (
         lib.filterAttrs (_: v: v != "") {
-          xkb-layout = config.services.xserver.xkb.layout;
-          xkb-model = config.services.xserver.xkb.model;
-          xkb-options = config.services.xserver.xkb.options;
-          xkb-variant = config.services.xserver.xkb.variant;
+          layout = config.services.xserver.xkb.layout;
+          model = config.services.xserver.xkb.model;
+          options = config.services.xserver.xkb.options;
+          variant = config.services.xserver.xkb.variant;
         }
       )
     );
 
     environment.systemPackages = [ cfg.package ];
 
-    # Install at least one monospace font, as otherwise the fallback is DejaVu Sans, a non-monospace font
-    fonts.packages = [ pkgs.hack-font ];
-
     systemd.packages = [ cfg.package ];
 
     systemd.services."kmsconvt@" = {
       serviceConfig = {
-        User = lib.mkIf (!cfg.config.libseat) "";
-        PAMName = lib.mkIf (!cfg.config.libseat) "";
+        User = lib.mkIf (!cfg.settings.libseat) "";
+        PAMName = lib.mkIf (!cfg.settings.libseat) "";
         Environment = [ "XKB_CONFIG_ROOT=${config.services.xserver.xkb.dir}" ];
         ExecStart = [
           "" # override upstream default with an empty ExecStart
           (builtins.concatStringsSep " " (
             [
               (lib.getExe cfg.package)
-              "--configdir"
-              configDir
+              "--config"
+              configFile
               "--vt=%I"
               "--no-switchvt"
               "--login"
@@ -196,49 +185,61 @@ in
 
     systemd.suppressedSystemUnits = [ "getty@.service" ];
 
-    security.pam.services.kmscon = lib.mkIf cfg.config.libseat {
-      useDefaultRules = false;
-      rules = {
-        auth = utils.pam.autoOrderRules [
+    security.pam.services = {
+      kmscon-lock = {
+        useDefaultRules = false;
+        rules.auth = utils.pam.autoOrderRules [
           {
-            name = "permit";
-            control = "required";
-            modulePath = "${config.security.pam.package}/lib/security/pam_permit.so";
-          }
-        ];
-        account = utils.pam.autoOrderRules [
-          {
-            name = "unix";
-            control = "required";
-            modulePath = config.security.pam.pam_unixModulePath;
-          }
-        ];
-        session = utils.pam.autoOrderRules [
-          {
-            name = "env";
-            control = "required";
-            modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
-            settings = {
-              conffile = "/etc/pam/environment";
-              readenv = 0;
-            };
-          }
-          {
-            name = "unix";
-            control = "required";
-            modulePath = config.security.pam.pam_unixModulePath;
-          }
-          {
-            name = "systemd";
-            control = "optional";
-            modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
-            settings = {
-              type = "tty";
-              class = "greeter";
-            };
+            name = "login";
+            control = "include";
+            modulePath = "login";
           }
         ];
       };
+      kmscon = lib.mkIf cfg.settings.libseat {
+        useDefaultRules = false;
+        rules = {
+          auth = utils.pam.autoOrderRules [
+            {
+              name = "permit";
+              control = "required";
+              modulePath = "${config.security.pam.package}/lib/security/pam_permit.so";
+            }
+          ];
+          account = utils.pam.autoOrderRules [
+            {
+              name = "unix";
+              control = "required";
+              modulePath = config.security.pam.pam_unixModulePath;
+            }
+          ];
+          session = utils.pam.autoOrderRules [
+            {
+              name = "env";
+              control = "required";
+              modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
+              settings = {
+                conffile = "/etc/pam/environment";
+                readenv = 0;
+              };
+            }
+            {
+              name = "unix";
+              control = "required";
+              modulePath = config.security.pam.pam_unixModulePath;
+            }
+            {
+              name = "systemd";
+              control = "optional";
+              modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
+              settings = {
+                type = "tty";
+                class = "greeter";
+              };
+            }
+          ];
+        };
+      };
     };
   };
 
diff --git a/nixos/tests/kmscon.nix b/nixos/tests/kmscon.nix
index 130db8f0bc4a..b75035731e2c 100644
--- a/nixos/tests/kmscon.nix
+++ b/nixos/tests/kmscon.nix
@@ -14,20 +14,15 @@
 
       services.getty.autologinUser = "alice";
 
-      hardware.graphics.enable = true;
-
-      fonts = {
-        fontconfig.enable = true;
-        packages = [ pkgs.nerd-fonts.jetbrains-mono ];
-      };
+      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
 
       services.kmscon = {
         enable = true;
         package = pkgs.kmscon;
-        config = {
-          font-name = "JetBrainsMono Nerd Font";
-          hwaccel = true;
-          term = "kmscon";
+        settings = {
+          font.name = "JetBrainsMono Nerd Font";
+          video.hwaccel = true;
+          terminal.term = "kmscon";
         };
       };
     };
