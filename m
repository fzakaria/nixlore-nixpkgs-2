From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Mon, 13 Jul 2020 17:15:35 +0000
Message-ID: <92936.rc453804168@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453306828@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453306828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453804168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +    services.yubikey-agent.pinentryFlavor = mkDefault defaultPinentryFlavor;
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    # This overrides the systemd user unit shipped with the
> +    # yubikey-agent package
> +    systemd.user.services.yubikey-agent = mkIf (cfg.pinentryFlavor != null) {

If works if you don't assign the whole `config` attrset at once:

```diff
index d378666b4f1..4c07b9227d6 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -7,19 +7,6 @@ with lib;
 let
   cfg = config.services.yubikey-agent;
 
-  # Copied from the gnupg module
-  xserverCfg = config.services.xserver;
-  defaultPinentryFlavor =
-    if xserverCfg.desktopManager.lxqt.enable
-    || xserverCfg.desktopManager.plasma5.enable then
-      "qt"
-    else if xserverCfg.desktopManager.xfce.enable then
-      "gtk2"
-    else if xserverCfg.enable || config.programs.sway.enable then
-      "gnome3"
-    else
-      null;
-
 in
 {
   ###### interface
@@ -46,41 +33,26 @@ in
           The package used for the yubikey-agent daemon.
         '';
       };
-
-      pinentryFlavor = mkOption {
-        type = types.nullOr (types.enum pkgs.pinentry.flavors);
-        example = "gnome3";
-        description = ''
-        Which pinentry interface to use. If not null, the path to the
-        pinentry binary will be provided to yubikey-agent by setting the PATH
-        appropriately in the systemd service and thus overrides the pinentry
-        option in the yubikey-agent package's default systemd unit.
-        If not set at all, it'll pick an appropriate flavor depending on the
-        system configuration (qt flavor for lxqt and plasma5, gtk2 for xfce
-        4.12, gnome3 on all other systems with X enabled, ncurses otherwise).
-      '';
-      };
-
     };
   };
 
-  config = {
-    services.yubikey-agent.pinentryFlavor = mkDefault defaultPinentryFlavor;
 
-    environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
+  config.environment = {
+    extraInit = optionalString cfg.enable ''
+      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/yubikey-agent/yubikey-agent.sock"
+      fi
+    '';
+    systemPackages = [ cfg.package ];
+  };
+
+  config.systemd = {
+    packages = [ cfg.package ];
 
     # This overrides the systemd user unit shipped with the
     # yubikey-agent package
-    systemd.user.services.yubikey-agent = mkIf (cfg.pinentryFlavor != null) {
-      path = [ pkgs.pinentry.${cfg.pinentryFlavor} ];
+    user.services.yubikey-agent = mkIf (config.programs.gnupg.agent.pinentryFlavor != null) {
+      path = [ pkgs.pinentry.${config.programs.gnupg.agent.pinentryFlavor} ];
     };
-
-    environment.extraInit = optionalString cfg.enable
-      ''
-        if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
-          export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/yubikey-agent/yubikey-agent.sock"
-        fi
-      '';
   };
 }
```
