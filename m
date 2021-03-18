From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: disable failing tests on darwin
Date: Thu, 18 Mar 2021 19:45:17 +0000
Message-ID: <116579.rc597193436@nixpkgs.nixlore.dev>
In-Reply-To: <116579.rc596574551@nixpkgs.nixlore.dev>
References: <116579@nixpkgs.nixlore.dev> <116579.rc596574551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116579#discussion_r597193436
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -33,6 +36,26 @@ stdenv.mkDerivation {
> [...]
> +  #  20 - CBLAS-xccblat2 (Failed)
> +  #  21 - CBLAS-xccblat3 (Failed)
> +  #  23 - CBLAS-xzcblat2 (Failed)
> +  #  24 - CBLAS-xzcblat3 (Failed)
> +  #
> +  # Upstream issue to track:
> +  # * https://github.com/Reference-LAPACK/lapack/issues/440
> +  ctestArgs = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";

Are we ok with just pushing this suggestion to staging-next as a fixup commit then?
