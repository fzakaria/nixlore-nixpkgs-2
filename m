From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sat, 26 Aug 2023 17:04:55 +0000
Message-ID: <249243.rc1306489753@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1306471664@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1306471664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1306489753
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -730,9 +730,16 @@ let
>              else res.options;
>          in opt.options // res //
>            { declarations = res.declarations ++ [opt._file];
> +            # In the case of modules that are generated dynamically, we won't
> +            # have exact declaration lines; fall back to just the file being
> +            # evaluated.
> +            declarationsWithLocations = res.declarationsWithLocations

This is mirroring definitionsWithLocations. I'm open to changing it, but it would make these inconsistent with each other. Although to be fair that one is only file granularity... like declarations (unlike definitions which is just defined values I think). 

This API could really go either way.
