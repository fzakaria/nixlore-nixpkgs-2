From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:24:23 +0000
Message-ID: <141212.rc754222363@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754222363
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13071,7 +13071,9 @@ with pkgs;
>    tinycc = callPackage ../development/compilers/tinycc { };
>  
>    tinygo = callPackage ../development/compilers/tinygo {
> -    inherit (llvmPackages_10) llvm clang-unwrapped lld;
> +    # Use same llvm version as upstream
> +    # https://github.com/tinygo-org/tinygo/blob/release/Makefile
> +    inherit (llvmPackages_11) llvm clang-unwrapped lld;

Currently working on upgrading to LLVM 12! And then hopefully to LLVM 13 soon after.
TinyGo indeed only supports one or two LLVM versions at a time.
