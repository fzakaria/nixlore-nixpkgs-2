From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Tue, 03 Aug 2021 14:55:59 +0000
Message-ID: <132449.rc681840455@nixpkgs.nixlore.dev>
In-Reply-To: <132449.rc681586955@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.rc681586955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r681840455
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -129,12 +129,9 @@ let
> [...]
>        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
> -      preferLocalBuild = true;
> -      allowSubstitutes = false;
> -      phases = ["installPhase"];
>        LANG = "en_US.UTF-8";
>        LOCALE_ARCHIVE = pkgs.lib.optionalString (buildPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";
> -      installPhase = ''
> +      runCommandLocal = ''

i only tested for compilation, not for execution. maybe we should address the change of `haskellSrc2nix` in a different PR.
