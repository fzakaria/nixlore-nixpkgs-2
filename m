From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: etc
Date: Wed, 10 Mar 2021 21:08:09 +0000
Message-ID: <115417.rc591872619@nixpkgs.nixlore.dev>
In-Reply-To: <115417.rc589635406@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev> <115417.rc589635406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417#discussion_r591872619
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -55,27 +55,47 @@ let
> [...]
> +        extraBuildInputs = [ ncurses which ];
>          propagatedBuildInputs = mathcomp-deps;
>  
>          buildFlags = optional withDoc "doc";
>  
>          preBuild = ''
>            patchShebangs etc/utils/ssrcoqdep || true
> +          patchShebangs etc/buildlibgraph || true

OK, right, I pushed a more robust script
