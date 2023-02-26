From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crystfel:_0.10.1_=E2=86=92_0.10.2?=
Date: Sun, 26 Feb 2023 21:34:32 +0000
Message-ID: <217982.rc1118156077@nixpkgs.nixlore.dev>
In-Reply-To: <217982.patch.fca0501c76e3@nixpkgs.nixlore.dev>
References: <217982@nixpkgs.nixlore.dev> <217982.patch.fca0501c76e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217982#discussion_r1118156077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -186,12 +186,13 @@ stdenv.mkDerivation rec {
> [...]
> -  ++ lib.optionals (!stdenv.isDarwin) [ slurm ]
>    # hdf5-external-filter-plugins doesn't link on Darwin
>    ++ lib.optionals (withBitshuffle && !stdenv.isDarwin) [ hdf5-external-filter-plugins ];
>  
> -  patches = [ ./link-to-argp-standalone-if-needed.patch ];
> +  patches = [
> +    ./link-to-argp-standalone-if-needed.patch
> +    (fetchpatch { url = "https://gitlab.desy.de/thomas.white/crystfel/-/commit/3c54d59e1c13aaae716845fed2585770c3ca9d14.diff"; hash = "sha256-oaJNBQQn0c+z4p1pnW4osRJA2KdKiz4hWu7uzoKY7wc="; })

```suggestion
    (fetchpatch {
      url = "https://gitlab.desy.de/thomas.white/crystfel/-/commit/3c54d59e1c13aaae716845fed2585770c3ca9d14.diff";
      hash = "sha256-oaJNBQQn0c+z4p1pnW4osRJA2KdKiz4hWu7uzoKY7wc=";
    })
```
