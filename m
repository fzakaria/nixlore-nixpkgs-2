From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: etc
Date: Mon, 08 Mar 2021 18:11:10 +0000
Message-ID: <115417.rc589639633@nixpkgs.nixlore.dev>
In-Reply-To: <115417.rc589635406@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev> <115417.rc589635406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417#discussion_r589639633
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

I'm not sure old versions of mathcomp contain this script, in which case `make doc` would not rely on it. I did not check though. Moreover if in the future we start using another tool to build the graph (or remove this one), the build would still go through, hence I prefer to leave the possibility for this patch to fail, while proceeding to the next steps in the build.
