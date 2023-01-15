From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sun, 15 Jan 2023 13:21:09 +0000
Message-ID: <210685.rc1070593198@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070256033@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070256033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070593198
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14743,15 +14743,20 @@ with pkgs;
> [...]
>  
> -  julia_16-bin = callPackage ../development/compilers/julia/1.6-bin.nix { };
> -  julia_18-bin = callPackage ../development/compilers/julia/1.8-bin.nix { };
> +  julia_16-bin =  let julia_16-bin' = callPackage ../development/compilers/julia/1.6-bin.nix { };
> +                  in callPackage ../development/compilers/julia/with-packages.nix { julia = julia_16-bin'; };
> +
> +  julia_18-bin = let julia_18-bin' = callPackage ../development/compilers/julia/1.8-bin.nix { };
> +                 in callPackage ../development/compilers/julia/with-packages.nix { julia = julia_18-bin'; };

I did it this way because defining a function which takes a compiler and returns an enhanced compiler avoids having to reorganize all compilers in an elegant way. What's you rationale?
