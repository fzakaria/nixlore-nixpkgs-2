From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.13.0 -> 7.0.1
Date: Fri, 31 Mar 2023 12:10:31 +0000
Message-ID: <216401.rc1154398632@nixpkgs.nixlore.dev>
In-Reply-To: <216401.rc1154147074@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev> <216401.rc1154147074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401#discussion_r1154398632
X-GitHub-Login: wegank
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

> therefore that seem strange. do they use a fork or something?

I think the standalone repo is actually a fork [for publication on ACM TOMS](https://github.com/ScottKolo/Mongoose/releases/tag/v2.0.4).
