From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: disable failing tests on darwin
Date: Wed, 17 Mar 2021 07:04:44 +0000
Message-ID: <116579.rc595757889@nixpkgs.nixlore.dev>
In-Reply-To: <116579.rc595709448@nixpkgs.nixlore.dev>
References: <116579@nixpkgs.nixlore.dev> <116579.rc595709448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116579#discussion_r595757889
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -33,6 +36,26 @@ stdenv.mkDerivation {
> [...]
> +  #
> +  # Upstream issue to track:
> +  # * https://github.com/Reference-LAPACK/lapack/issues/440
> +  ctestArgs = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${ctestArgs}

Right, bash applies both field splitting and filename expansion at the same time when we don't put variable in quotes. We generally want prior but not the latter. A workaround would be to wrap in `set -o noglob`/`set +o noglob`, but we might as well keep this as is. The situation with things like that should improve with advent of `__stucturedAttrs`.
