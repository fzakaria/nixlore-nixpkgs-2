From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 11:43:28 +0000
Message-ID: <249243.rc1299362562@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299362562
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -730,9 +730,10 @@ let
>              else res.options;
>          in opt.options // res //
>            { declarations = res.declarations ++ [opt._file];
> +            declarationsWithLocations = res.declarationsWithLocations ++ optional (opt._loc != null) opt._loc;

```suggestion
            declarationsWithLocations = res.declarationsWithLocations ++ optional (opt.pos != null) opt.pos;
```
