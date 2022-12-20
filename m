From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 20 Dec 2022 18:38:45 +0000
Message-ID: <195606.rc1053635352@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.3597e7e518b2@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.3597e7e518b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1053635352
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13889,18 +13889,17 @@ with pkgs;
>    };
>  
>    inherit (callPackages ../development/compilers/crystal {
> -    llvmPackages = if stdenv.system == "aarch64-darwin" then llvmPackages_11 else llvmPackages_10;
> +    llvmPackages = llvmPackages_13;

Something I don't get from the x86-darwing error is that it refers to clang-11, but shouldn't it refer to clang-13?

Maybe we could try sticking with llvmPackages_11 here? I'm not sure for the underlying reason, but the llvm package in nixpkgs points to 11.

Or we are missing some path to use llvmPackages_13.clang
