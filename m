From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: use shellcheck only where supported
Date: Fri, 07 Jul 2023 20:16:43 +0000
Message-ID: <240348.rc1256416944@nixpkgs.nixlore.dev>
In-Reply-To: <240348.patch.2c5990f03aac@nixpkgs.nixlore.dev>
References: <240348@nixpkgs.nixlore.dev> <240348.patch.2c5990f03aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240348#discussion_r1256416944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -347,12 +347,20 @@ rec {
> [...]
>        checkPhase =
> +        # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
> +        # but we still want to use writeShellApplication on those platforms
> +        let
> +          shellcheckSupported = (builtins.tryEval ghc.bootPkgs.ghc).success;
> +          shellcheckCommand = lib.optionalString shellcheckSupported ''
> +            # use shellcheck which does not include docs
> +            # pandoc takes long to build and documentation isn't needed for in nixpkgs usage

```suggestion
            # pandoc takes long to build and documentation isn't needed for just running the cli
```
