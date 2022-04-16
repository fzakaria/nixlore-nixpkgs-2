From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 09:38:01 +0000
Message-ID: <168748.rc851608811@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.0c75c477a792@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.0c75c477a792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851608811
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -5,7 +5,11 @@ final: prev: let
>  
>    ### CuDNN
>  
> -  buildCuDnnPackage = args: callPackage ./generic.nix {} args;
> +  buildCuDnnPackage = args:
> +    let
> +      useCudatoolkitRunfile = lib.versionOlder args.fullVersion "11.4.0";

I'd move it to `args`, but I'd have to split `8.3.2.44` into two instances - pre and post cuda 11.4 - and adjust the selector expression smh... I'll keep it this way, I guess
