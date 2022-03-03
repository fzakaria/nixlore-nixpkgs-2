From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 01:04:06 +0000
Message-ID: <162374.rc818230419@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc817295416@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc817295416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r818230419
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
> @@ -107,8 +107,8 @@ let
>    '' + lib.optionalString (!enableProfiledLibs) ''
>      GhcLibWays = "v dyn"
>    '' + lib.optionalString enableRelocatedStaticLibs ''
> -    GhcLibHcOpts += -fPIC
> -    GhcRtsHcOpts += -fPIC
> +    GhcLibHcOpts += -fPIC -fexternal-dynamic-refs
> +    GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs

Thanks for the link to the blog post.  It says:

> When evaluating template Haskell splices, GHC will execute compiled expressions in its built-in bytecode interpreter and this code has to be compatible with the RTS of GHC itself. In short, a GHC configured with a dynamic RTS will not be able to load static Haskell libraries to evaluate template Haskell splices.

It then goes on to say:

> We need to build GHC with a static RTS and to make sure that Haskell code is compiled as position independent code so that it can be loaded into a running GHC for template Haskell splices.

Both of these statements make sense of course, but they don't seem to explain why `-fexternal-dynamic-refs` is necessary.
