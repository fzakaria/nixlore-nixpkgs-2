From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 27 Jul 2023 20:18:12 +0000
Message-ID: <243050.rc1276779214@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261060450@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261060450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1276779214
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        ExecStart = ''
> +          ${cfg.package}/bin/libretranslate \
> +            --host ${cfg.host} \
> +            --port ${toString cfg.port} \
> +            ${lib.optionalString cfg.enableApiKeys "--api-keys"} \
> +            ${lib.optionalString cfg.disableWebUI "--disable-web-ui"} \
> +            ${lib.optionalString cfg.updateModels "--update-models"} \
> +            ${lib.optionalString (cfg.threads != null) "--threads ${toString cfg.threads}"} \

This variant gives me an error.
```diff
index 919469d5a19..99eceeaa548 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -2,6 +2,7 @@

 let
   cfg = config.services.libretranslate;
+  format = pkgs.formats.yaml {};
   ltmanageKeysCli = pkgs.writeShellScriptBin "ltmanage-keys" ''
     set -a
     export HOME="/var/lib/libretranslate"
@@ -85,13 +86,10 @@ in {
         description = lib.mdDoc "Configure nginx as a reverse proxy for LibreTranslate.";
       };
       extraArgs = lib.mkOption {
-        type = with lib.types; listOf str;
-        default = [ ];
-        example = [
-          "--debug"
-          "--disable-files-translation"
-        ];
-        description = lib.mdDoc "Extra arguments passed to the LibreTranslate.";
+        default = {};
+        type = lib.types.submodule {
+          freeformType = format.type;
+        };
       };
     };
   };
@@ -122,7 +120,7 @@ in {
             ${lib.optionalString cfg.disableWebUI "--disable-web-ui"} \
             ${lib.optionalString cfg.updateModels "--update-models"} \
             ${lib.optionalString (cfg.threads != null) "--threads ${toString cfg.threads}"} \
-            ${lib.concatStringsSep " " cfg.extraArgs}
+            ${lib.concatStringsSep " --" cfg.extraArgs}
         '';
         WorkingDirectory = cfg.dataDir;
         User = cfg.user;

```

```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /home/user/nixpkgs/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /home/user/nixpkgs/lib/modules.nix:768:9:

          767|     in warnDeprecation opt //
          768|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          769|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is a set while a list was expected
```
