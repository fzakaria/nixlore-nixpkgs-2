From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: 1.1.6 -> unstable-2021-02-04; use ocaml 4.10
Date: Sat, 20 Mar 2021 15:18:20 +0000
Message-ID: <117032.rc598123507@nixpkgs.nixlore.dev>
In-Reply-To: <117032.patch.a1d9d4ea21ce@nixpkgs.nixlore.dev>
References: <117032@nixpkgs.nixlore.dev> <117032.patch.a1d9d4ea21ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117032#discussion_r598123507
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sks/default.nix b/pkgs/servers/sks/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>      sed -i \
>        -e "s:^LIBDB=.*$:LIBDB=-ldb:g" \
>        Makefile.local
> +
> +    make cryptokit-1.7/README.txt

WOW... I've never seen an upstream hack like that...
https://github.com/SKS-Keyserver/sks-keyserver/blob/1.1.6/Makefile#L286

IMO we should document that part as the way this works is far from obvious, e.g.:
```suggestion
    # TODO: Drop after the next update (this patch is required for building with OCaml 4.04).
    # Note: The make command is required to generate cryptokit-1.7/src/stubs-md5.c earlier for substituteInPlace.
    make cryptokit-1.7/README.txt
```

Other than that it LGTM.
