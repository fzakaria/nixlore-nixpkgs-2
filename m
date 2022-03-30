From: "rgrinberg" <rgrinberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cmdliner: Use the upstream Makefile build rules
Date: Wed, 30 Mar 2022 18:52:49 +0000
Message-ID: <166150.rc838863963@nixpkgs.nixlore.dev>
In-Reply-To: <166150.patch.75457f3ad9ca@nixpkgs.nixlore.dev>
References: <166150@nixpkgs.nixlore.dev> <166150.patch.75457f3ad9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166150#discussion_r838863963
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
> @@ -25,17 +42,15 @@ stdenv.mkDerivation rec {
>      inherit (param) sha256;
>    };
>  
> -  nativeBuildInputs = [ ocaml ocamlbuild findlib topkg ];
> -  buildInputs = [ topkg ];
> +  nativeBuildInputs = [ ocaml ocamlbuild findlib ];
> +  buildInputs = build.buildInputs or [];
>    propagatedBuildInputs = [ result ];

Somewhat unrelated: why is result propagated if it's not even a dependency of cmdliner?
