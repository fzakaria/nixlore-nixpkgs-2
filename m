From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 09 Jan 2022 23:29:30 +0000
Message-ID: <119132.rc780846116@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r780846116
X-GitHub-Login: happysalada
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

Do you know which dependency tries to write to the node_modules ?
It might be good to add it as a comment, just to know in case they get rid of the dependency then we can get rid of that line.
