From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `nixos/nixpkgs`: Don't check when `_module.args.pkgs` is set
Date: Fri, 23 Jun 2023 16:08:59 +0000
Message-ID: <238136.rc1239999931@nixpkgs.nixlore.dev>
In-Reply-To: <238136.patch.895ac1763416@nixpkgs.nixlore.dev>
References: <238136@nixpkgs.nixlore.dev> <238136.patch.895ac1763416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238136#discussion_r1239999931
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -910,6 +910,47 @@ let
> [...]
> +            defsByAttr =
> +              lib.zipAttrs (
> +                lib.concatLists (
> +                  lib.concatMap
> +                    ({ value, ... }@def:
> +                      map
> +                        (lib.mapAttrsToList (k: value: { ${k} = def // { inherit value; }; }))
> +                        (lib.pushDownProperties value)

```suggestion
                        (pushDownProperties value)
```
