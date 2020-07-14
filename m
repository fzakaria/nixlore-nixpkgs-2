From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 14 Jul 2020 22:14:56 +0000
Message-ID: <92621.rc454676518@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454184115@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454184115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r454676518
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +        createHome = true;
> +        isSystemUser = true;
> +      };
> +    });
> +
> +    users.groups = optionalAttrs (cfg.group == "navidrome") ({
> +      navidrome = {
> +        name = "navidrome";

It doesn't exist that option:
```
error: The option `users.groups.navidrome.description' defined in `[...]/nixpkgs/nixos/.(use '--show-trace' to show detailed location information)
```
Now I simply wrote `navidrome = {};`
