From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.21 -> 0.3.24
Date: Fri, 29 Sep 2023 09:07:12 +0000
Message-ID: <255443.rc1341107573@nixpkgs.nixlore.dev>
In-Reply-To: <255443.rc1341072578@nixpkgs.nixlore.dev>
References: <255443@nixpkgs.nixlore.dev> <255443.rc1341072578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255443#discussion_r1341107573
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -141,15 +141,15 @@ let
> [...]
>      owner = "xianyi";
>      repo = "OpenBLAS";
>      rev = "v${version}";
> -    sha256 = "sha256-F6cXPqQai4kA5zrsa8E0Q7dD9zZHlwZ+B16EOGNXoXs=";
> +    sha256 = "sha256-IuXhrZRB3o7kbnivv/6En/aAeF2F18sQw9pKs1WEJc4=";
>    };
>  
>    patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [

The loongarch64 cross [seems broken](https://hydra.nixos.org/eval/1799599?filter=loongarch64&compare=1799523&full=), and part of this patch doesn't apply. I think I'll leave it as is until Gentoo upgrades to 0.3.24.

EDIT: Proposed #258032 to fix the loongarch64 stdenv regression.
