From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: add withIasl option
Date: Wed, 01 Feb 2023 05:04:02 +0000
Message-ID: <213825.rc1092768030@nixpkgs.nixlore.dev>
In-Reply-To: <213825.rc1092666182@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev> <213825.rc1092666182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825#discussion_r1092768030
X-GitHub-Login: squalus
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

Done. Moved the make flags into `makeFlags`.
