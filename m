From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sun, 17 Apr 2022 08:49:45 +0000
Message-ID: <168748.rc851724567@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851666597@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851666597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851724567
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,14 @@
> [...]
>  , lib
> -, cudatoolkit
> +, zlib
> +, useCudatoolkitRunfile ? false
> +, cudaVersion
> +, cudaMajorVersion
> +, cudatoolkit # if cuda>=11: only used for .cc
> +, libcublas ? null # cuda <11 doesn't ship redist packages

This must be `? null` because for `cudaPacakges_{10,...,11_3}` there's no `libcublas`
