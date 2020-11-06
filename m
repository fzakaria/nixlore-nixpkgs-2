From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.apron: split into multiple outputs
Date: Fri, 06 Nov 2020 18:17:56 +0000
Message-ID: <102720.rc518924015@nixpkgs.nixlore.dev>
In-Reply-To: <102720.rc517455501@nixpkgs.nixlore.dev>
References: <102720@nixpkgs.nixlore.dev> <102720.rc517455501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102720#discussion_r518924015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
> @@ -13,8 +13,21 @@ stdenv.mkDerivation rec {
> [...]
> +    ./configure -prefix $out
> +    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
> +    runHook postConfigure
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $dev/lib
> +    mv $out/lib/ocaml $dev/lib/

``install -Dm555 $out/lib/ocaml $dev/lib``
