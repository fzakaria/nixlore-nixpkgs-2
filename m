From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Sat, 13 Jan 2024 10:21:06 +0000
Message-ID: <243050.rc1451437915@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1441139197@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1441139197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1451437915
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,197 @@
> [...]
> +          ${cfg.package}/bin/libretranslate \
> +            '--host' '${cfg.host}' \
> +            '--port' '${toString cfg.port}' \
> +            ${lib.optionalString cfg.enableApiKeys "'--api-keys'"} \
> +            ${lib.optionalString cfg.disableWebUI "'--disable-web-ui'"} \
> +            ${lib.optionalString cfg.updateModels "'--update-models'"} \
> +            ${lib.optionalString (cfg.threads != null) "'--threads' '${toString cfg.threads}'"} \
> +            ${lib.cli.toGNUCommandLineShell { } cfg.extraArgs}

This change throws an error:
```
       … while evaluating the attribute 'config.system.build.toplevel'

         at /home/lafiel/works/src-nix/nixpkgs/lib/modules.nix:322:9:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          323|         _module = checked (config._module);

       … while calling the 'seq' builtin

         at /home/lafiel/works/src-nix/nixpkgs/lib/modules.nix:322:18:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: syntax error, unexpected end of file, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE

       at /home/lafiel/works/src-nix/nixpkgs/nixos/modules/services/web-apps/libretranslate.nix:184:52:

          183|         locations."^~ /static/" = {
          184|           alias = "${cfg.package.static-compressed}/share/libretranslate/static/";
             |                                                    ^
          185|         };

```
