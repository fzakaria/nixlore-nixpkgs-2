From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sat, 19 Mar 2022 13:07:50 +0000
Message-ID: <162745.rc830482287@nixpkgs.nixlore.dev>
In-Reply-To: <162745@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830482287
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ ocaml findlib ];
> -  buildInputs = [ astring pprint ];
> +  propagatedBuildInputs = [ astring pprint ];

It might be worth moving the `bin/` directory to a separate output then.
