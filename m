From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: use shellcheck only where supported
Date: Wed, 02 Aug 2023 09:36:19 +0000
Message-ID: <240348.rc1281658048@nixpkgs.nixlore.dev>
In-Reply-To: <240348.rc1256427004@nixpkgs.nixlore.dev>
References: <240348@nixpkgs.nixlore.dev> <240348.rc1256427004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240348#discussion_r1281658048
X-GitHub-Login: sternenseemann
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

All the checks proposed here are (slightly) incorrect. That using `meta.platforms` is not possible is a slight oversight, namely that (shallowly) evaluating `passthru` (which `mkDerivation` needs to do) forces `binDistUsed`. I'll correct that separately and then it should be possible again to use `meta.platforms`.

The correct check for `shellcheck`'s availability is `lib.meta.availableOn stdenv.buildPlatform shellcheck.compiler` which checks if the compiler we *would* use to build `shellcheck` itself is available. I need to warn you though that `meta.platforms` is imperfect, so there may be some edge cases, but I'm not sure if this applies to any platforms `stdenv` supports as a build platform. This is improved in #212188.

Edit: #246805
