From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Mon, 07 Jun 2021 22:16:16 +0000
Message-ID: <125896.rc646976981@nixpkgs.nixlore.dev>
In-Reply-To: <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r646976981
X-GitHub-Login: jnetod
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

```suggestion
  version = "1.0.0-beta3_${builtins.substring 0 7 src.rev}";
```
