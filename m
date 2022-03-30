From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cmdliner: Use the upstream Makefile build rules
Date: Wed, 30 Mar 2022 22:13:40 +0000
Message-ID: <166150.rc839009257@nixpkgs.nixlore.dev>
In-Reply-To: <166150.rc838863963@nixpkgs.nixlore.dev>
References: <166150@nixpkgs.nixlore.dev> <166150.rc838863963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166150#discussion_r839009257
X-GitHub-Login: bcc32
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

It appears to be a dependency of cmdliner-1.0.2.  I'm adding a small cleanup patch to this PR to limit the dependency to that version.
