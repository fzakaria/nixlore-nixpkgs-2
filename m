From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 04 Mar 2022 11:25:11 +0000
Message-ID: <162745.rc819489878@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc819474335@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc819474335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r819489878
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlgmpidl/default.nix b/pkgs/development/ocaml-modules/mlgmpidl/default.nix
> @@ -10,10 +10,9 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ perl ocaml findlib mpfr camlidl ];
> -  buildInputs = [ gmp mpfr ];
> +  buildInputs = [ perl gmp mpfr ocaml findlib camlidl ];
>  
> -  strictDeps = true;
> +  strictDeps = false;

This might not be needed, let me test it again
