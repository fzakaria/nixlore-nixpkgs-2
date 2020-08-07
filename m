From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 21:40:46 +0000
Message-ID: <94783.rc467288384@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc467265475@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc467265475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467288384
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +      default = (pkgs.python3.withPackages (p: with p; [
> +        pkgs.python3Packages.jupyterhub
> +        pkgs.python3Packages.jupyterlab
> +      ]));
> +      description = ''
> +        Python environment to run jupyterlab
> +
> +        Customizing will affect the packages available in the

This option will also configure the (lab/notebook) extensions that are available for all kernels (javascript). Currently jupyterlab extensions are hard to work with but this will also more configuration that is needed for the user experience.
