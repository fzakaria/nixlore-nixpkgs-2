From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujs: 1.2.0 -> 1.3.2
Date: Wed, 30 Nov 2022 21:06:48 +0000
Message-ID: <203664.rc1036441960@nixpkgs.nixlore.dev>
In-Reply-To: <203664.patch.47aefa51ccf8@nixpkgs.nixlore.dev>
References: <203664@nixpkgs.nixlore.dev> <203664.patch.47aefa51ccf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203664#discussion_r1036441960
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
> @@ -1,14 +1,23 @@
> [...]
>      url = "https://mujs.com/downloads/mujs-${version}.tar.xz";
> -    sha256 = "sha256-ZpdtHgajUnVKI0Kvc9Guy7U8x82uK2jNoBO33c+SMjM=";
> +    sha256 = "sha256-SIZZP8aIsM3M0x5ey+Wv560b7iOqaeZnuHGv1d/GQMM=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [
> +    (fetchpatch {
> +      name = "darwin-failures.patch";

```suggestion
      # ld: library not found for -l:libmujs.a
      name = "darwin-failures.patch";
```
