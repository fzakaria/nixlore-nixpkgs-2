From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 17:49:13 +0000
Message-ID: <168213.rc847589797@nixpkgs.nixlore.dev>
In-Reply-To: <168213.rc847207970@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev> <168213.rc847207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#discussion_r847589797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -12,7 +12,8 @@ assert stdenv.targetPlatform == stdenv.hostPlatform;
>  let
>    useLLVM = !stdenv.targetPlatform.isx86;
>  
> -  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux";
> +  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux"
> +                || stdenv.hostPlatform.isPower64;

Well, that's intentional... I can't imagine that endianness affects whether or not `ncurses6` should be used.  Frankly I'm not sure under what conditions that variable should be set or why (if you know please tell me and I will add a comment) but it seems to have something to do with 64-bit systems, which is why I set it to `true` for 64-bit powerpc.  Also, it does in fact work correctly... I have `nix-tree` now!  Hooray!

In general we should be moving away from using `builtins.system`; it's sort of `nix`'s ad-hoc platform taxonomy that doesn't represent things like abi and libc.

Also I think you have a typo there with `linx`.  That's another reason to use the predicates from `inspect.nix` rather than string comparison.
