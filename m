From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 22 Feb 2022 20:07:40 +0000
Message-ID: <161344.rc812315674@nixpkgs.nixlore.dev>
In-Reply-To: <161344.rc812207885@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.rc812207885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r812315674
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bolt/default.nix b/pkgs/development/ocaml-modules/bolt/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1c807wrpxra9sbb34lajhimwra28ldxv04m570567lh2b04n38zy";
>    };
>  
> -  buildInputs = [ ocaml findlib ocamlbuild which camlp4 ];
> +  nativeBuildInputs = [ ocaml findlib ocamlbuild which ];
> +  buildInputs = [ camlp4 ];

Now that strictDeps is set, it only builds with camlp4 in nativeBuildInputs. That answers the question :)
