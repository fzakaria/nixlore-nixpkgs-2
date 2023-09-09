From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Sat, 09 Sep 2023 13:25:58 +0000
Message-ID: <243050.rc1320564774@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261060450@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261060450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1320564774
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

@h7x4 that variant doesn't work either
```diff
diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index 919469d5a193..12c31861b33d 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -85,7 +85,7 @@ in {
         description = lib.mdDoc "Configure nginx as a reverse proxy for LibreTranslate.";
       };
       extraArgs = lib.mkOption {
-        type = with lib.types; listOf str;
+        type = with lib.types; attrsOf str;
         default = [ ];
         example = [
           "--debug"
@@ -122,7 +122,7 @@ in {
             ${lib.optionalString cfg.disableWebUI "--disable-web-ui"} \
             ${lib.optionalString cfg.updateModels "--update-models"} \
             ${lib.optionalString (cfg.threads != null) "--threads ${toString cfg.threads}"} \
-            ${lib.concatStringsSep " " cfg.extraArgs}
+            ${lib.cli.toGNUCommandLineShell { } cfg.extraArgs}
         '';
         WorkingDirectory = cfg.dataDir;
         User = cfg.user;
```
Configuration:
```
    extraArgs = {
      "debug"
      "url-prefix translate"
    };
```
Error:
```
error:
       … while evaluating the attribute 'config'

         at /home/user/nixpkgs/lib/modules.nix:320:9:

          319|         options = checked options;
          320|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          321|         _module = checked (config._module);

       … while calling the 'seq' builtin

         at /home/user/nixpkgs/lib/modules.nix:320:18:

          319|         options = checked options;
          320|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          321|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: syntax error, unexpected '"', expecting '.' or '='

       at /etc/nixos/configuration.nix:158:7:

          157|       "debug"
          158|       "url-prefix translate"
             |       ^
          159|     };
building Nix...
```
