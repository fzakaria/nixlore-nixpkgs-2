From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Wed, 02 Mar 2022 09:24:57 +0000
Message-ID: <162374.rc817499343@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc817295416@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc817295416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r817499343
X-GitHub-Login: rnhmjoj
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

I have to admit I'm baffled by this too and was kind of expecting the haskell maintainers would know better.
Basically, I'm implementing the solution proposed in this blog post: https://www.tweag.io/blog/2020-09-30-bazel-static-haskell/.
