From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 19 Oct 2023 18:12:32 +0000
Message-ID: <259070.rc1365936861@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1365868957@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1365868957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1365936861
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

Flippin heck I forgot about those.
