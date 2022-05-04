From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Wed, 04 May 2022 11:09:30 +0000
Message-ID: <161977.rc864711283@nixpkgs.nixlore.dev>
In-Reply-To: <161977.rc864522423@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.rc864522423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r864711283
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -70,9 +70,9 @@ let
>        { case = range "8.7" "8.10";  out = ocamlPackages_4_09; }
>        { case = range "8.5" "8.6";   out = ocamlPackages_4_05; }
>      ] ocamlPackages_4_12;
> -  ocamlNativeBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
> +  ocamlNativeBuildInputs = [ ocamlPackages.ocaml ]
>      ++ optional (coqAtLeast "8.14") ocamlPackages.dune_2;
> -  ocamlBuildInputs = []
> +  ocamlBuildInputs = [ ocamlPackages.findlib ]

With this PR, `ocamlBuildInputs` are now propagated, so I suppose that your suggestion could translate to moving `findlib` to `propagatedNativeBuildInputs`.
