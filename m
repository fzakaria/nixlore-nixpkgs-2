From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: 1.1.6 -> unstable-2021-02-04; use ocaml 4.10
Date: Sat, 20 Mar 2021 15:22:24 +0000
Message-ID: <117032.rc598123894@nixpkgs.nixlore.dev>
In-Reply-To: <117032.rc598123507@nixpkgs.nixlore.dev>
References: <117032@nixpkgs.nixlore.dev> <117032.rc598123507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117032#discussion_r598123894
X-GitHub-Login: sternenseemann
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

Considering <https://www.cvedetails.com/cve/CVE-2017-9772/>, I'm thinking I might have another check if we can use OCaml 4.07 with patches from master or something
