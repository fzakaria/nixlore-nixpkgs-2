From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 04 Jan 2024 00:16:22 +0000
Message-ID: <243050.rc1441139197@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1441139197
X-GitHub-Login: h7x4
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

Could alternatively write it like this, since we're already using `toGNUCommandLineShell`. Also makes it possible for the user to override the flags if they wish.

```suggestion
          ${cfg.package}/bin/libretranslate ${lib.cli.toGNUCommandLineShell { }
            (cfg.extraArgs // {
              inherit (cfg) host port threads;
              api-keys = cfg.enableApiKeys;
              disable-web-ui = cfg.disableWebUI;
              update-models = cfg.updateModels;       
            })
          }
```
