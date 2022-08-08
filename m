From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Mon, 08 Aug 2022 16:29:03 +0000
Message-ID: <140890.rc940437814@nixpkgs.nixlore.dev>
In-Reply-To: <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev> <140890.patch.82c5c3c9a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#discussion_r940437814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -320,7 +320,18 @@ let
> [...]
>                };
> +        unitConfig =
> +          if !dynamicRefreshEnabled
> +            then {}
> +          else
> +            {
> +              StartLimitIntervalSec = 0;
> +            };

```suggestion
        unitConfig = lib.optionalAttrs !dynamicRefreshEnabled {
          StartLimitIntervalSec = 0;
        };
```
