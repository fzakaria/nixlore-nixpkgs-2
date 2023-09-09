From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: silence error on non-x86_64 with clang
Date: Sat, 09 Sep 2023 11:26:52 +0000
Message-ID: <251447.rc1320544034@nixpkgs.nixlore.dev>
In-Reply-To: <251447.patch.ac6177eb1cef@nixpkgs.nixlore.dev>
References: <251447@nixpkgs.nixlore.dev> <251447.patch.ac6177eb1cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251447#discussion_r1320544034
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

This seems reasonable.

I have two questions:

1. My understanding is that GHC has a single version (or a range of versions) of LLVM that it supports.  Would a better fix here be hard-coding the LLVM version used in `pkgs/top-level/haskell-packages.nix`?  We already do this for a few of our compilers, if I recall correctly.
2. In theory it is alright to merge this before https://github.com/NixOS/nixpkgs/pull/241692 is merged in?  Even if we end up hard-coding the LLVM version in `pkgs/top-level/haskell-packages.nix` to something earlier than 16, then the changes in this PR won't negatively effect anything, right?  This is basically just silencing a warning, right?
