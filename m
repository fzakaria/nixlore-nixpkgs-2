From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8104: add ghc-8.10.4
Date: Fri, 26 Feb 2021 17:12:02 +0000
Message-ID: <114458.rc583789753@nixpkgs.nixlore.dev>
In-Reply-To: <114458.patch.8a0ee311d8fa@nixpkgs.nixlore.dev>
References: <114458@nixpkgs.nixlore.dev> <114458.patch.8a0ee311d8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114458#discussion_r583789753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -0,0 +1,256 @@
> [...]
> +    (if useLLVM then "perf-cross" else "perf-cross-ncg")
> +
> +, # Whether to disable the large address space allocator
> +  # necessary fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
> +  disableLargeAddressSpace ? stdenv.targetPlatform.isDarwin && stdenv.targetPlatform.isAarch64
> +}:
> +
> +assert !enableIntegerSimple -> gmp != null;

I thinks this could be removed from all ghc.
