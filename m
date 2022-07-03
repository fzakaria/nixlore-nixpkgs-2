From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Sun, 03 Jul 2022 17:01:22 +0000
Message-ID: <180015.rc912512828@nixpkgs.nixlore.dev>
In-Reply-To: <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.patch.e53425ac5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r912512828
X-GitHub-Login: alexreinking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6959,7 +6959,7 @@ with pkgs;
>    halibut = callPackage ../tools/typesetting/halibut { };
>  
>    halide = callPackage ../development/compilers/halide {
> -    llvmPackages = llvmPackages_9;
> +    llvmPackages = llvmPackages_12;

Halide 14 should really be built against LLVM 14, if you can manage it. LLVM 12 is actually older than Halide 14 supports. The rule is that Halide version N claims compatibility with LLVM N, N-1, and N+1
