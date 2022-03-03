From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 11:55:31 +0000
Message-ID: <162374.rc818584147@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc817295416@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc817295416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r818584147
X-GitHub-Login: sternenseemann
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

The GHC man page reads:

> Generate code for linking against dynamic libraries

I assume this means that the RTS will have some kind of dynamic library loading facilities even of static (Haskell?) archives, so the byte code interpreter / whatever used by TH will actually work. `-fPIC` also serves this purpose.
