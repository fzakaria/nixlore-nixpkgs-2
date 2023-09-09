From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: silence error on non-x86_64 with clang
Date: Sat, 09 Sep 2023 16:35:55 +0000
Message-ID: <251447.rc1320604648@nixpkgs.nixlore.dev>
In-Reply-To: <251447.rc1320544034@nixpkgs.nixlore.dev>
References: <251447@nixpkgs.nixlore.dev> <251447.rc1320544034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251447#discussion_r1320604648
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.4.2.nix b/pkgs/development/compilers/ghc/9.4.2.nix
> @@ -288,6 +288,10 @@ stdenv.mkDerivation (rec {
>        'MinBootGhcVersion="8.10"'
>    '';
>  
> +  # Silence unused function warning due to `popcount16` being defined on all platforms but used only
> +  # on x86_64. This results in an error due to `-Werror`.
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && !targetPlatform.isx86_64) "-Wno-unused-function";

> GHC 9.4.x does specify an LLVM version, but isn’t that for the LLVM backend?

Ah, I see, so you're saying that there is a difference between the clang version used for compiling GHC, and the version passed as the LLVM backend?

I'm not very familiar with area, so maybe I should let someone else do the review here.

> when I drop this patch from my clang 16 branch (to get the specific error and check the build process), it builds successfully

Ah, I see.  I wonder what changed for you?

So I guess this PR might end up not being needed?
