From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 18:01:52 +0000
Message-ID: <168748.rc851412579@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851117691@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851117691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851412579
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,13 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, zlib
> +, cudaVersion
> +, cudaMajorVersion
> +, cudatoolkit # only used for .cc
> +, libcublas

- `libcublas` now optional
- `cudatoolkit` not optional because using passthru `cc`
- cuda versions are present in cudaPackages_10 too

I've checked that all `cudaPackgaes_*.cudnn` evaluate into an `outPath`
