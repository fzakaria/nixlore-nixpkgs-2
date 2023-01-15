From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sun, 15 Jan 2023 13:21:31 +0000
Message-ID: <210685.rc1070593227@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070256214@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070256214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070593227
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14743,15 +14743,20 @@ with pkgs;
> [...]
>    julia_18 = callPackage ../development/compilers/julia/1.8.nix { };
>  
>    julia-lts-bin = julia_16-bin;
>    julia-stable-bin = julia_18-bin;
>    julia-bin = julia-stable-bin;
>  
> +  julia2nix = callPackage ../development/julia-modules/julia2nix.nix { julia = julia-bin; };
> +

I agree, but I'm getting  `ERROR: Unable to find compatible target in system image.`
