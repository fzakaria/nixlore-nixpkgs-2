From: "Kaleo" <kaleocheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/picom: add useLocalConfig option
Date: Sun, 05 Jun 2022 11:10:01 +0000
Message-ID: <176373.patch.a1c4cc9a6fdf@nixpkgs.nixlore.dev>
In-Reply-To: <176373@nixpkgs.nixlore.dev>
References: <176373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176373/commits/a1c4cc9a6fdf9f3993e2733b4e5bb7d98bdcd646
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is to allow user to use their own picom config.
The current cfg does not include all picoms options, so user
have to use `services.picom.settings` for some options
like blur-*, considering most picom users alreay have their
own picom config, it's easier for them by this option.

For reference from picom man page:
> If --config is not used, picom will seek for a configuration
 file in $XDG_CONFIG_HOME/picom.conf (~/.config/picom.conf, usually),
 then $XDG_CONFIG_HOME/picom/picom.conf, then $XDG_CONFIG_DIRS/picom.conf
 (often /etc/xdg/picom.conf), then $XDG_CONFIG_DIRS/picom/picom.conf.
---
 nixos/modules/services/x11/picom.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index b40e20bcd357..f21adf385879 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -62,6 +62,14 @@ in {
       '';
     };
 
+    useLocalConfig = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether or not to use local config file(e.g. ~/.config/picom.conf)
+      '';
+    };
+
     experimentalBackends = mkOption {
       type = types.bool;
       default = false;
@@ -320,7 +328,8 @@ in {
       };
 
       serviceConfig = {
-        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}"
+        ExecStart = "${pkgs.picom}/bin/picom"
+          + (optionalString (!cfg.useLocalConfig) " --config ${configFile}")
           + (optionalString cfg.experimentalBackends " --experimental-backends");
         RestartSec = 3;
         Restart = "always";
