From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 03 Oct 2021 20:08:39 +0000
Message-ID: <107056.rc720880252@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.72a434112994@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.72a434112994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r720880252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -28,27 +31,37 @@ stdenv.mkDerivation rec {
> [...]
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ removeReferencesTo ]
> -    ++ optional (gfortran != null) gfortran;
> +    ++ optional fortranSupport fortran;
>  
>    buildInputs = []

```suggestion
  buildInputs =
```
lib.optional(s) returns an empty [] when false.
