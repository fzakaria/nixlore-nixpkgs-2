From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 20:09:31 +0000
Message-ID: <161344.rc813275840@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r813275840
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
> @@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "09fqxwdib7r9yxynknc9gv3jw2hnhj5cak7q5jngk6m8rzvmhfcc";
>    };
>  
> -  buildInputs = [ ocaml findlib camlp4 ];
> +  nativeBuildInputs = [ ocaml findlib ];
> +  buildInputs = [ camlp4 ];

camlp4 should go to nativeBuildInputs
