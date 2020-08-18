From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.cuda: Mark as unfree because of deps
Date: Tue, 18 Aug 2020 23:32:55 +0000
Message-ID: <95771.rc472550083@nixpkgs.nixlore.dev>
In-Reply-To: <95771.patch.108c60705e31@nixpkgs.nixlore.dev>
References: <95771@nixpkgs.nixlore.dev> <95771.patch.108c60705e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95771#discussion_r472550083
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2760,6 +2760,7 @@ dont-distribute-packages:
>    - boolector
>    - ccelerate-cuda
>    - cplex-hs
> +  - cuda # 2020-08-18 because of dependency nvidia-x11
>    - cublas
>    - cufft
>    - cusolver

I think it makes sense to move it here, especially because things like cublas and cufft are here.

Although it is unfortunate that Hydra (or whatever is responsible for this), isn't smart enough to automatically figure out this shouldn't be built because it has dependencies that aren't free.
