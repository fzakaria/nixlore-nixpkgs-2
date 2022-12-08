From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdstan: unbreak on aarch64-linux
Date: Thu, 08 Dec 2022 08:29:12 +0000
Message-ID: <203381.rc1043059912@nixpkgs.nixlore.dev>
In-Reply-To: <203381.patch.79a7bab63067@nixpkgs.nixlore.dev>
References: <203381@nixpkgs.nixlore.dev> <203381.patch.79a7bab63067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203381#discussion_r1043059912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -1,14 +1,25 @@
> [...]
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/stan-dev/cmdstan/releases/download/v${version}/cmdstan-${version}.tar.gz";
> +      sha256 = "sha256-BMqRRWIC/Z7It2qkESJd9L3ycyxvA6NHiWbAvzVMzIQ=";
> +    };
> +    x86_64-linux = x86_64-darwin;
>    };
> +  src = srcs.${stdenv.hostPlatform.system};

Missing or throw unsupported system otherwise this is a syntax error on other paltforms.
