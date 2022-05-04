From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Wed, 04 May 2022 07:22:12 +0000
Message-ID: <161977.rc864522423@nixpkgs.nixlore.dev>
In-Reply-To: <161977.patch.d8d318a54f4f@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.patch.d8d318a54f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r864522423
X-GitHub-Login: ulrikstrid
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

`findlib` is a executable that should be in `nativeBuildInputs` otherwise you'll break `useStrict`
