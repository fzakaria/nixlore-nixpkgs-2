From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Fri, 06 May 2022 07:48:08 +0000
Message-ID: <161977.rc866573238@nixpkgs.nixlore.dev>
In-Reply-To: <161977.rc866092823@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.rc866092823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r866573238
X-GitHub-Login: ulrikstrid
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

`ocamlbuild` is (mainly) used as an executable and should therefore be `propagatedNativeBuildInputs` I think?
