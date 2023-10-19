From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 19 Oct 2023 22:07:11 +0000
Message-ID: <259070.rc1366186893@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1365868957@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1365868957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1366186893
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -191,23 +191,26 @@ let
> [...]
> -  defaultHardeningFlags = if stdenv.hostPlatform.isMusl &&
> -      # Except when:
> -      #    - static aarch64, where compilation works, but produces segfaulting dynamically linked binaries.
> -      #    - static armv7l, where compilation fails.
> -      !(stdenv.hostPlatform.isAarch && stdenv.hostPlatform.isStatic)
> -    then supportedHardeningFlags
> -    else lib.remove "pie" supportedHardeningFlags;
> +  knownHardeningFlags = [

Honestly think this is too tricky to do without introducing a bizarre two-way dependency between `mkDerivation` and the wrappers. And attempting to bring the `knownHardeningFlags` into the wrappers alongside `defaultHardeningFlags` causes all sorts of problems around bootstrapping and use of unwrapped compilers/binutils because all of a sudden `mkDerivation` has an empty `knownHardeningFlags` which causes it to throw errors if any derivation happens to use `hardeningDisable` or `hardeningEnable`.
