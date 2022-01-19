From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replace minimumOCamlVersion to minimalOCamlVersion
Date: Wed, 19 Jan 2022 09:02:19 +0000
Message-ID: <155506.rc787503323@nixpkgs.nixlore.dev>
In-Reply-To: <155506.patch.34928594ba37@nixpkgs.nixlore.dev>
References: <155506@nixpkgs.nixlore.dev> <155506.patch.34928594ba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155506#discussion_r787503323
X-GitHub-Login: sternenseemann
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

If at all, it should be done via the `passthru` argument to `mkDerivation`. I think, though in practice we can leave it as is (or alternative drop the `removeAttrs`?).
