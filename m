From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ligo: 0.60.0 -> 0.64.2
Date: Tue, 02 May 2023 14:55:07 +0000
Message-ID: <228539.rc1182669409@nixpkgs.nixlore.dev>
In-Reply-To: <228539.patch.02cda04c0a15@nixpkgs.nixlore.dev>
References: <228539@nixpkgs.nixlore.dev> <228539.patch.02cda04c0a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228539#discussion_r1182669409
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -21,18 +29,26 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $OCAMLFIND_DESTDIR/stublibs
> +  buildPhase = ''
> +    make -C hacl-star-raw build-c
> +    make -C hacl-star-raw build-bindings
>    '';
>  
> -  installTargets = "install-hacl-star-raw";
> +  installPhase = ''

runHook missing
