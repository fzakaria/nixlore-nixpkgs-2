From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Mon, 25 Jul 2022 16:01:52 +0000
Message-ID: <182840.rc929052625@nixpkgs.nixlore.dev>
In-Reply-To: <182840@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#discussion_r929052625
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13873,7 +13873,13 @@ with pkgs;
>      stdenv = gcc7Stdenv;
>    }));
>  
> -  llvmPackages_latest = llvmPackages_13;
> +  llvmPackages_latest = recurseIntoAttrs (callPackage ../development/compilers/llvm/git ({

I think llvmPackages_latest should be the latest *stable* version, which is tested more than the latest git version.
For example mesa uses llvmPackages_latest as the shader compiler on amd gpus (so this could even break mesa when the llvm C api gets backwards-incompatible changes).

Adding a new llvmPackages_git for the experimental version sounds better to me.
