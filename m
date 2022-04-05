From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 21:34:26 +0000
Message-ID: <167016.rc843280931@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843195748@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843195748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843280931
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8380,26 +8366,18 @@ in {
> [...]
> +      cudnn = prev.cudnn_8_1_1;
> +    });
>      # -> setting a custom magma should be unnecessary with v1.11.0
> -    magma = pkgs.magma.override { cudatoolkit = pkgs.cudatoolkit_10; };
> -
> -    # -> nccl_cudatoolkit_11
> -    nccl = pkgs.nccl.override { cudatoolkit = pkgs.cudatoolkit_10; };
> +    magma = pkgs.magma.override { inherit cudaPackages; };

It's `cudaPackages` from the `let ... in` expr. But this won't be required now that staging has been merged
