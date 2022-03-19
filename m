From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sat, 19 Mar 2022 13:05:40 +0000
Message-ID: <162745.rc830482101@nixpkgs.nixlore.dev>
In-Reply-To: <162745@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830482101
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocb-stubblr/default.nix b/pkgs/development/ocaml-modules/ocb-stubblr/default.nix
> @@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
>    patches = [ ./pkg-config.patch ];
>  
>    nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
> -  buildInputs = [ topkg ocamlbuild ];
> +  buildInputs = [ topkg ];
>  
> -  propagatedBuildInputs = [ astring ];
> +  propagatedBuildInputs = [ astring ocamlbuild ];

Why treating differently topkg and ocamlbuild?
