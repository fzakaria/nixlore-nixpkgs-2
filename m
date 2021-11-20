From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libisl: Make derivations generic, add 0.24
Date: Sat, 20 Nov 2021 09:54:38 +0000
Message-ID: <146693.rc753657754@nixpkgs.nixlore.dev>
In-Reply-To: <146693.patch.b35312f538f0@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev> <146693.patch.b35312f538f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693#discussion_r753657754
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
> @@ -1,29 +1,16 @@
> [...]
> -  buildInputs = [ gmp ];
> +{ callPackage, lib, stdenv, fetchurl, gmp }:
>  
> +callPackage ./generic.nix rec {
> +  version = "0.20";
> +  urls = [
> +    "mirror://sourceforge/libisl/libisl-${version}.tar.xz"
> +    "https://libisl.sourceforge.io/libisl-${version}.tar.xz"

```suggestion
    "mirror://sourceforge/libisl/isl-${version}.tar.xz"
    "https://libisl.sourceforge.io/isl-${version}.tar.xz"
```

same goes for the others, I think
