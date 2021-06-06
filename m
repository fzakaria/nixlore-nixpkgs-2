From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use LLVM's libunwind on RISC-V
Date: Sun, 06 Jun 2021 04:02:05 +0000
Message-ID: <125753.rc646069378@nixpkgs.nixlore.dev>
In-Reply-To: <125753.rc646068952@nixpkgs.nixlore.dev>
References: <125753@nixpkgs.nixlore.dev> <125753.rc646068952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125753#discussion_r646069378
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16823,8 +16823,9 @@ in
>  
>    libutempter = callPackage ../development/libraries/libutempter { };
>  
> -  libunwind = if stdenv.isDarwin
> -    then darwin.libunwind
> +  libunwind =
> +    if stdenv.isDarwin then darwin.libunwind
> +    else if stdenv.hostPlatform.isRiscV then llvmPackages_latest.libunwind

Currently it's [set to 9](https://github.com/NixOS/nixpkgs/blob/4df31757808eeebe5761bdc80481d0c0a473b4cf/pkgs/top-level/all-packages.nix#L11460) because it's the lowest LLVM version with riscv64 officially supported. However, LLVM libunwind did not gain support for RISC-V until LLVM 10.
