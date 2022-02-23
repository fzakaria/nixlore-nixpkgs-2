From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 20:09:43 +0000
Message-ID: <161344.rc813275986@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r813275986
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
> @@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1bbdp5j18s582mmyd7qiaq1p08g2ag4gl7x65pmzahbhg719hjda";
>    };
>  
> -  buildInputs = [ ocaml findlib camlp4 ];
> +  nativeBuildInputs = [ ocaml findlib ];
> +  buildInputs = [ camlp4 ];

camlp4 should go to nativeBuildinputs
