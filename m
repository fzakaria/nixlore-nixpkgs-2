From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: use shellcheck only where supported
Date: Sat, 08 Jul 2023 09:10:09 +0000
Message-ID: <240348.rc1257183369@nixpkgs.nixlore.dev>
In-Reply-To: <240348.rc1256427004@nixpkgs.nixlore.dev>
References: <240348@nixpkgs.nixlore.dev> <240348.rc1256427004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240348#discussion_r1257183369
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -347,12 +347,20 @@ rec {
>        '';
>  
>        checkPhase =
> +        # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
> +        # but we still want to use writeShellApplication on those platforms
> +        let
> +          shellcheckSupported = (builtins.tryEval ghc.bootPkgs.ghc).success;

Don't you mean `buildPlatform`? Also this evaluates to `true`. I think it's because the platform support in the ghc expression is implemented with `throw`
