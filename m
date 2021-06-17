From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Thu, 17 Jun 2021 18:04:06 +0000
Message-ID: <125896.rc653816344@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646976981@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646976981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r653816344
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> +      clang-unwrapped.lib
> +    ];
> +  };
> +  cuda = cudaPackages.cudatoolkit_11;
> +in stdenv.mkDerivation rec {
>    pname = "terra";
> -  version = "1.0.0pre1175_${builtins.substring 0 7 src.rev}";
> +  version = "1.0.0-beta3";

Got this fixed in [`c49d9ad` (#125896)](https://github.com/NixOS/nixpkgs/pull/125896/commits/c49d9adc385ccff57ef020456f3700fe6878619d).
