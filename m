From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 05 May 2022 16:25:50 +0000
Message-ID: <161977.rc866098504@nixpkgs.nixlore.dev>
In-Reply-To: <161977.rc866092823@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.rc866092823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r866098504
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/simple-io/default.nix b/pkgs/development/coq-modules/simple-io/default.nix
> @@ -11,11 +11,9 @@ with lib; mkCoqDerivation {
> [...]
>    release."1.3.0".sha256 = "1yp7ca36jyl9kz35ghxig45x6cd0bny2bpmy058359p94wc617ax";
> -  extraNativeBuildInputs = (with coq.ocamlPackages; [ cppo zarith ]);
> -  propagatedBuildInputs = [ coq-ext-lib ]
> -  ++ (with coq.ocamlPackages; [ ocaml ocamlbuild ]);
> -
>    mlPlugin = true;
> +  nativeBuildInputs = (with coq.ocamlPackages; [ cppo ocamlbuild ]);
> +  propagatedBuildInputs = [ coq-ext-lib ];

should it be in `nativeBuildInputs` or `propagatedNativeBuildInputs` ?
