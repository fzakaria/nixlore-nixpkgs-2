From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pylint: 2.14.5 -> 2.15.5
Date: Sat, 19 Nov 2022 03:32:07 +0000
Message-ID: <201080.rc1027027136@nixpkgs.nixlore.dev>
In-Reply-To: <201080@nixpkgs.nixlore.dev>
References: <201080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201080#discussion_r1027027136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -35,6 +35,9 @@ let common = { version, sha256, patches ? [ ] }:
>        ++ optionals ocamlBindings [ ocaml findlib zarith ]
>      ;
>      propagatedBuildInputs = [ python.pkgs.setuptools ];
> +    passthru.optional-dependencies = {
> +      python = [ python.pkgs.setuptools ];
> +    };

passthru.optional-dependencies should only be used for extras that can be installed via ``pip install abc[extra]``.
