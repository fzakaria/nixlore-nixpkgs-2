From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 07 Dec 2023 07:08:41 +0000
Message-ID: <243050.rc1418479957@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261060450@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261060450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1418479957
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

This variant doesn't work either:
```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /home/lafiel/nixpkgs/lib/attrsets.nix:864:11:

          863|         || pred here (elemAt values 1) (head values) then
          864|           head values
             |           ^
          865|         else

       … while evaluating the attribute 'value'

         at /home/lafiel/nixpkgs/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `services.libretranslate.extraArgs.debug' is not of type `string'. Definition values:
       - In `/etc/nixos/configuration.nix': true

```
