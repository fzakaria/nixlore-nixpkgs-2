From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: 1.1.6 -> unstable-2021-02-04; use ocaml 4.10
Date: Sat, 20 Mar 2021 15:40:19 +0000
Message-ID: <117032.rc598125935@nixpkgs.nixlore.dev>
In-Reply-To: <117032.rc598123507@nixpkgs.nixlore.dev>
References: <117032@nixpkgs.nixlore.dev> <117032.rc598123507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117032#discussion_r598125935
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

Luckily that CVE shouldn't be an issue for us as from the description it should only apply to "binaries marked as setuid" - at least the official NixOS module should be fine (and no one else should setuid it). But other CVEs might apply and using a newer OCaml version seems like a good idea in general.

Alternatively we could also consider marking the package as insecure, using a newer version from the master branch, or asking upstream what they recommend / if they could e.g. tag a pre-release or something like that.

AFAIK sks's development is pretty much dead (or in the process - it's still being used though) and there are newer alternatives like https://gitlab.com/hagrid-keyserver/hagrid/.
Also: Feel free to add yourself as maintainer if you're actively using it (I'm not using it anymore so you could also remove me).
