From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.13.0 -> 7.0.1
Date: Fri, 31 Mar 2023 23:08:23 +0000
Message-ID: <216401.rc1154985805@nixpkgs.nixlore.dev>
In-Reply-To: <216401.rc1154147074@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev> <216401.rc1154147074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401#discussion_r1154985805
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -35,35 +37,69 @@ stdenv.mkDerivation rec {
> [...]
> +    for docdir in */Doc; do
> +      local name="$(dirname "$docdir")"
> +      local dest_dir="$doc/share/doc/$name"
> +
> +      if [[ $name = Mongoose || $name = GraphBLAS ]]; then
> +        # Mongoose and GraphBLAS are packaged separately
> +        continue
> +      fi

The maintainer clarified:

>The version of Mongoose inside the SuiteSparse repo is the primary version now. I've already taken over its maintenance.


https://github.com/DrTimothyAldenDavis/SuiteSparse/issues/25#issuecomment-1491888063
