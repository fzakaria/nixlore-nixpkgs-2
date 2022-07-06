From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list mesonFlags
Date: Wed, 06 Jul 2022 09:12:36 +0000
Message-ID: <180302.rc914608167@nixpkgs.nixlore.dev>
In-Reply-To: <180302.patch.ca2ca8b194d6@nixpkgs.nixlore.dev>
References: <180302@nixpkgs.nixlore.dev> <180302.patch.ca2ca8b194d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180302#discussion_r914608167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -361,26 +361,26 @@ else let
> [...]
> -      # Provide default values for outputHashMode and outputHashAlgo because
> -      # most people won't care about these anyways
> -      outputHashAlgo = attrs.outputHashAlgo or "sha256";
> -      outputHashMode = attrs.outputHashMode or "recursive";
> -    } // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> -      mesonFlags = if mesonFlags == null then null else let
> -        # See https://mesonbuild.com/Reference-tables.html#cpu-families
>          cpuFamily = platform: with platform;

Needs to be indented one deeper.
