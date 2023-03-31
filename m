From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.13.0 -> 7.0.1
Date: Fri, 31 Mar 2023 11:49:45 +0000
Message-ID: <216401.rc1154379673@nixpkgs.nixlore.dev>
In-Reply-To: <216401.rc1154147074@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev> <216401.rc1154147074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401#discussion_r1154379673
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

>We have mongoose at 2.0.4

that is the latest available version https://github.com/ScottKolo/Mongoose/releases

>while suitesparse has 3.0.4

they maintain a fork in their repo. i guess that's bad practice, but mongoose seem unmaintained (no change since 2020)

https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/dev/Mongoose/Doc/ChangeLog

the relevant change seem to be

>integers: int (32-bit) and SuiteSparse_long (nominally 64-bit) replaced
        with int32_t and int64_t.

if that is needed for suitesparse to work, we should use their version.

it seem no other package in nixpkgs uses mongoose, so it seem fine

For reference: Here is an issue to properly use the system dependencies https://github.com/DrTimothyAldenDavis/SuiteSparse/issues/25
