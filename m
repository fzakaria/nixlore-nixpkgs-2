From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.13.0 -> 7.0.1
Date: Fri, 31 Mar 2023 07:59:07 +0000
Message-ID: <216401.rc1154147074@nixpkgs.nixlore.dev>
In-Reply-To: <216401.patch.de8830310834@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev> <216401.patch.de8830310834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401#discussion_r1154147074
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

```suggestion
      if [[ $name = GraphBLAS ]]; then
        # GraphBLAS are packaged separately
        continue
      fi
```

We have mongoose at `2.0.4`, while suitesparse has `3.0.4`. I guess we shouldn't package mongoose separately anymore.
