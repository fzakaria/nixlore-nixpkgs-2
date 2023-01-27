From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Fri, 27 Jan 2023 12:01:00 +0000
Message-ID: <210686.rc1088881734@nixpkgs.nixlore.dev>
In-Reply-To: <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1088881734
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,44 @@ let
> [...]
>  
>          plugins = mkOption {
> -          type = types.listOf types.path;
> -          default = [];
> +          type = with types; coercedTo
> +            (listOf path)
> +            (l: warn "setting this option with a list is deprecated"
> +              listToAttrs (map (p: nameValuePair (p.name or throw "${p} does not have a name") p) l))

```suggestion
              listToAttrs (map (p: nameValuePair (p.name or (throw "${p} does not have a name")) p) l))
```

`or` is weird. Fixes https://github.com/NixOS/nixpkgs/pull/210686#issuecomment-1406392148
