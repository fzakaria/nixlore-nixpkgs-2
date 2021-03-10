From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: etc
Date: Wed, 10 Mar 2021 20:27:14 +0000
Message-ID: <115417.rc591847361@nixpkgs.nixlore.dev>
In-Reply-To: <115417.rc589635406@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev> <115417.rc589635406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417#discussion_r591847361
X-GitHub-Login: SuperSandro2000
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

> the build would still go through

That should be avoided. It could silently break the package and cost a lot more debugging afterwards.
