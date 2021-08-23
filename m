From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 23 Aug 2021 03:18:40 +0000
Message-ID: <93883.rc693625618@nixpkgs.nixlore.dev>
In-Reply-To: <93883.rc692869299@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev> <93883.rc692869299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#discussion_r693625618
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/github-packages.nix b/pkgs/development/r-modules/github-packages.nix
> @@ -0,0 +1,11 @@
> [...]
> +#
> +# Rscript generate-r-packages.R github >new && mv new github-packages.nix
> +
> +{ self, derive }:
> +let derive2 = derive { snapshot = "2020-08-05"; };
> +in with self; {
> + lgpr = derive2 { name="lgpr"; version="0.33.2"; sha256="14i1vf9119cypjnacy43flfzx3lsjhax5zg33h4kjsyjbfl68ngi"; depends=[MASS Rcpp bayesplot ggplot2 ggpubr rstan rstantools]; url = "https://github.com/jtimonen/lgpr"; rev = "5a25fa8a1b21a34f915461802e21f592184d6e67"; };
> +  posterior = derive2 { name="posterior"; version="0.1.0"; sha256="08psb9cknkva4awbrz38pdr7ssic0za31hji4i90vjb0vdnjn4k0"; depends=[abind checkmate rlang tibble]; url = "https://github.com/stan-dev/posterior"; rev = "4794130b548511c9861fc0085ba5a677afeba6fe"; };

Whitespace changes need to be fixed in generate_R_packages.nix

https://github.com/NixOS/nixpkgs/pull/93883/files#diff-4ea5c3043feb8024dd1eec5aff584f428483c9d21c9fd3ea4a1d9e5f3e279045R106
