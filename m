From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replace minimumOCamlVersion to minimalOCamlVersion
Date: Wed, 19 Jan 2022 11:53:30 +0000
Message-ID: <155506.rc787671200@nixpkgs.nixlore.dev>
In-Reply-To: <155506.rc787503323@nixpkgs.nixlore.dev>
References: <155506@nixpkgs.nixlore.dev> <155506.rc787503323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155506#discussion_r787671200
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -31,12 +31,13 @@ stdenv.mkDerivation ({
> [...]
>  
>    nativeBuildInputs = [ ocaml Dune findlib ] ++ nativeBuildInputs;
>  
>    meta = (args.meta or {}) // { platforms = args.meta.platforms or ocaml.meta.platforms; };
> -
> -})
> +})) // {
> +  inherit (args) minimumOCamlVersion minimalOCamlVersion;

Ofborg says it works if passing both arguments directly through mkDerivation, I did tried concatenating the mkDerivation result to both arguments basically to avoid rebuilding the packages but it seems that doesn't matter.
