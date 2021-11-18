From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Thu, 18 Nov 2021 14:15:59 +0000
Message-ID: <134252.rc752282674@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689649299@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689649299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r752282674
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -64,10 +96,27 @@ in
> [...]
>        ];
> -      preStart = ''
> +      preStart = if cfg.declarativeConfig == null then ''
>          if [ ! -f ${configFile} ]; then
>            ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
>          fi
> +      '' else ''
> +        set -u

> place your configuration file containing all your secrets under /var/lib/nzbget

Agreed that would work. Is it possible to provision a file outside of `/etc` with NixOS? That is the crux of the issue. I'd like to have my config fully declared without having to add in logic to build the config file with secrets and move it to the host.

Using [sops-nix](https://github.com/Mic92/sops-nix) I'm able to pass my secret config via a file, `configFile = config.sops.secrets."nzbget/config".path;`, and configure everything else with the `settings` option.

---
Here is the actual implementation at this point in time. These may break in the future since this is a branch under heavy work.

The import diff of `nzbget` is:
```diff
diff --git 1/home/kyle/src/nixpkgs/nixos/modules/services/misc/nzbget.nix 2/./modules/system_modules/nzbget.nix
index 27c5f2e..b90df45 100644
--- 1/home/kyle/src/nixpkgs/nixos/modules/services/misc/nzbget.nix
+++ 2/./modules/system_modules/nzbget.nix
@@ -3,10 +3,9 @@
 with lib;
 
 let
-  cfg = config.services.nzbget;
+  cfg = config.systemFoundry.services.nzbget;
   pkg = pkgs.nzbget;
   stateDir = "/var/lib/nzbget";
-  configFile = "${stateDir}/nzbget.conf";
   configOpts = concatStringsSep " " (mapAttrsToList (name: value: "-o ${name}=${escapeShellArg (toStr value)}") cfg.settings);
   toStr = v:
     if v == true then "yes"
@@ -15,16 +14,8 @@ let
     else v;
 in
 {
-  imports = [
-    (mkRemovedOptionModule [ "services" "misc" "nzbget" "configFile" ] "The configuration of nzbget is now managed by users through the web interface.")
-    (mkRemovedOptionModule [ "services" "misc" "nzbget" "dataDir" ] "The data directory for nzbget is now /var/lib/nzbget.")
-    (mkRemovedOptionModule [ "services" "misc" "nzbget" "openFirewall" ] "The port used by nzbget is managed through the web interface so you should adjust your firewall rules accordingly.")
-  ];
-
-  # interface
-
   options = {
-    services.nzbget = {
+    systemFoundry.services.nzbget = {
       enable = mkEnableOption "NZBGet";
 
       user = mkOption {
@@ -39,13 +30,19 @@ in
         description = "Group under which NZBGet runs";
       };
 
+      configFile = mkOption {
+        type = types.path;
+        default = "${stateDir}/nzbget.conf";
+        description = "Path to config file. Useful for reading secrets from disk";
+      };
+
       settings = mkOption {
         type = with types; attrsOf (oneOf [ bool int str ]);
-        default = {};
+        default = { };
         description = ''
           NZBGet configuration, passed via command line using switch -o. Refer to
           <link xlink:href="https://github.com/nzbget/nzbget/blob/master/nzbget.conf"/>
-          for details on supported values.
+          for details on supported values. These values override the `configFile` option.
         '';
         example = {
           MainDir = "/data";
@@ -57,7 +54,7 @@ in
   # implementation
 
   config = mkIf cfg.enable {
-    services.nzbget.settings = {
+    systemFoundry.services.nzbget.settings = {
       # allows nzbget to run as a "simple" service
       OutputMode = "loggable";
       # use journald for logging
@@ -83,8 +80,8 @@ in
       ];
 
       preStart = ''
-        if [ ! -f ${configFile} ]; then
-          ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
+        if [ ! -f ${cfg.configFile} ]; then
+          ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${cfg.configFile}
         fi
       '';
 
@@ -95,7 +92,7 @@ in
         Group = cfg.group;
         UMask = "0002";
         Restart = "on-failure";
-        ExecStart = "${pkg}/bin/nzbget --server --configfile ${stateDir}/nzbget.conf ${configOpts}";
+        ExecStart = "${pkg}/bin/nzbget --server --configfile ${cfg.configFile} ${configOpts}";
         ExecStop = "${pkg}/bin/nzbget --quit";
       };
     };
```
- [Usage of the `configFile` option](https://github.com/KyleOndy/dotfiles/blob/9adf77d48150de9c926808545c617ec6bb78ebfd/hosts/util_dmz/configuration.nix#L36-L62)
- [version of `nzbget.nix` with the option reintroduced](https://github.com/KyleOndy/dotfiles/blob/home-infra/modules/system_modules/nzbget.nix)
