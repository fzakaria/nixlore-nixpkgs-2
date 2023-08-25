From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: ensure first run and clean up
Date: Fri, 25 Aug 2023 17:08:21 +0000
Message-ID: <251356.rc1305927549@nixpkgs.nixlore.dev>
In-Reply-To: <251356.patch.ffee2aacef7e@nixpkgs.nixlore.dev>
References: <251356@nixpkgs.nixlore.dev> <251356.patch.ffee2aacef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251356#discussion_r1305927549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -6,13 +6,20 @@ let
> [...]
> -  isMorPLocate = (isMLocate || isPLocate);
> +  isMorPLocate = isMLocate || isPLocate;
>    isFindutils = hasPrefix "findutils" cfg.locate.name;
> +  boolToStr = bool:
> +    if bool then "yes" else "no";
> +  autoRun = cfg.interval != "never";
> +  dir = "/var/cache/locate"; # it gets its own directory in which it can do whatever it wants
> +  db = "${dir}/locatedb";

```suggestion
  db = "/var/cache/locate/locatedb";
```
