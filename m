From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use LLVM's libunwind on RISC-V
Date: Sun, 06 Jun 2021 03:56:56 +0000
Message-ID: <125753.rc646068952@nixpkgs.nixlore.dev>
In-Reply-To: <125753.patch.64509dbd186f@nixpkgs.nixlore.dev>
References: <125753@nixpkgs.nixlore.dev> <125753.patch.64509dbd186f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125753#discussion_r646068952
X-GitHub-Login: Ericson2314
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

What is the default LLVM for RISC-V? is it also the latest?
