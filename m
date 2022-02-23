From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 20:10:02 +0000
Message-ID: <161344.rc813276215@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r813276215
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk/2.14.0.nix b/pkgs/development/ocaml-modules/lablgtk/2.14.0.nix
> @@ -16,8 +16,8 @@ stdenv.mkDerivation (rec {
>      sha256 = "1fnh0amm7lwgyjdhmlqgsp62gwlar1140425yc1j6inwmgnsp0a9";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ ocaml findlib gtk2 libgnomecanvas gtksourceview camlp4 ];
> +  nativeBuildInputs = [ pkg-config ocaml findlib ];
> +  buildInputs = [ gtk2 libgnomecanvas gtksourceview camlp4 ];

camlp4 should go to nativeBuildInputs
