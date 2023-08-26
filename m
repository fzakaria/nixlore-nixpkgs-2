From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sat, 26 Aug 2023 15:24:29 +0000
Message-ID: <249243.rc1306471664@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1306471664
X-GitHub-Login: roberth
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

"Location" has also been defined to be the option path, option path prefix or that kind of thing.

Also these are only the locations, so I think `declarationPositions` would be a better name.
