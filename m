From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 13 May 2022 12:20:30 +0000
Message-ID: <119132.rc872339802@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc780846116@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc780846116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r872339802
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -318,7 +318,8 @@ in rec {
>          mv $NIX_BUILD_TOP/temp "$PWD/deps/${pname}"
>          cd $PWD
>  
> -        ln -s ${deps}/deps/${pname}/node_modules "deps/${pname}/node_modules"
> +        cp -r "${deps}/deps/${pname}/node_modules" "deps/${pname}/node_modules"
> +        chmod -R +w "deps/${pname}/node_modules"

This is still a major blocker, in that it doesn't make sense to merge this PR as is. It breaks other stuff using yarn2nix.
I tried to track down how to get rid of `babel<7.7.0` and it looks like there are only two packages using it:

- https://github.com/absinthe-graphql/absinthe-socket
- https://github.com/jumpn/utils-graphql

Both packages haven't seen changes in years and I'm a bit scared of bumping their babel version as I somehow expect a lot of stuff to break.
