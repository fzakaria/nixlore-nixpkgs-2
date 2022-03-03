From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 10:05:01 +0000
Message-ID: <162374.rc818499050@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc818237113@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc818237113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r818499050
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.0.2.nix b/pkgs/development/compilers/ghc/9.0.2.nix
> @@ -106,8 +106,8 @@ let
>    '' + lib.optionalString (!enableProfiledLibs) ''
>      GhcLibWays = "v dyn"
>    '' + lib.optionalString enableRelocatedStaticLibs ''
> -    GhcLibHcOpts += -fPIC
> -    GhcRtsHcOpts += -fPIC
> +    GhcLibHcOpts += -fPIC -fexternal-dynamic-refs
> +    GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs

Thanks, I added something like this.
