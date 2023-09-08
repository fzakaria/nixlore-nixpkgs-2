From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Fri, 08 Sep 2023 09:41:37 +0000
Message-ID: <249243.rc1319626464@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1309989665@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1309989665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1319626464
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -554,11 +554,11 @@ let
>                else
>                  mapAttrs
>                    (n: option:
> -                    [{ inherit (module) _file; options = option; }]
> +                    [{ inherit (module) _file; pos = builtins.unsafeGetAttrPos n subtree; options = option; }]

Not necessarily, since we get garbage for a lot of options anyway, so this wouldn't improve that much I don't think.

```
dev/nixpkgs2 » rg attrsets.nix ../nixpkgs/opts-tags | wc -l
957
dev/nixpkgs2 » cat ../nixpkgs/opts-tags | wc -l
11201
```
