From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Wed, 10 Aug 2022 17:52:00 +0000
Message-ID: <182840.rc942738513@nixpkgs.nixlore.dev>
In-Reply-To: <182840.rc929052625@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev> <182840.rc929052625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#discussion_r942738513
X-GitHub-Login: primeos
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

Just some notes:

Yes, so far `llvmPackages_git` was intentionally in `aliases.nix` so that the CI tests fail if something in Nixpkgs starts to depend on it (which would likely start to happen but there should be few to none exceptions where `llvmPackages_git` is required). It also prevents Hydra from building `llvmPackages_git` (but I guess building it on Hydra should be fine).

Moving this to `all-packages.nix` should probably be fine as long as someone checks the reverse dependencies from time to time.

PS: But in general I'd recommend to put such (basically unrelated) changes into dedicated PRs as each additional change will IMO usually slow reviews down (at least if it requires additional discussion).
