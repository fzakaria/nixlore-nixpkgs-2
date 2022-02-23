From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 19:47:01 +0000
Message-ID: <161344.rc813258607@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r813258607
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camomile/0.8.2.nix b/pkgs/development/ocaml-modules/camomile/0.8.2.nix
> @@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0x43pjxx70kgip86mmdn08s97k4qzdqc8i79xfyyx28smy1bsa00";
>    };
>  
> -  buildInputs = [ocaml findlib camlp4];
> +  nativeBuildInputs = [ ocaml findlib ];
> +  buildInputs = [ camlp4 ];

camlp4 goes to nativeBuildInputs
