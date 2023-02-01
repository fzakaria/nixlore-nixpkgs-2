From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: add withIasl option
Date: Wed, 01 Feb 2023 01:45:40 +0000
Message-ID: <213825.rc1092666182@nixpkgs.nixlore.dev>
In-Reply-To: <213825.patch.6a73e4303e0f@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev> <213825.patch.6a73e4303e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825#discussion_r1092666182
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -57,7 +58,9 @@ let
>        buildPhase = ''
>          export CROSSGCC_VERSION=$(cat .crossgcc_version)
>          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
> -      '';
> +      '' + (lib.optionalString withIasl ''
> +        make iasl CPUS=$NIX_BUILD_CORES DEST=$out
> +      '');

I think we should rework this part. setting `makeFlags` and so on instead of override buildPhase.
