From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 19:47:19 +0000
Message-ID: <161344.rc813258823@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r813258823
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camomile/0.8.5.nix b/pkgs/development/ocaml-modules/camomile/0.8.5.nix
> @@ -14,7 +14,10 @@ stdenv.mkDerivation {
>      sha256 = "167279lia6qx62mdcyc5rjsi4gf4yi52wn9mhgd9y1v3754z7fwb";
>    })];
>  
> -  buildInputs = [ocaml findlib camlp4];
> +  nativeBuildInputs = [ocaml findlib ];
> +  buildInputs = [ camlp4];

camlp4 goes to nativeBuildInputs
