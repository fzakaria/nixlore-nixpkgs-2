From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Thu, 06 Aug 2020 17:45:46 +0000
Message-ID: <94783.rc466582255@nixpkgs.nixlore.dev>
In-Reply-To: <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r466582255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +with lib;
> +
> +let
> +
> +  cfg = config.services.jupyterhub;
> +
> +  jupyterhub_env = pkgs.python3.withPackages (p: with p; cfg.hubPackages);
> +  jupyterlab_env = pkgs.python3.withPackages (p: with p; cfg.jupyterPackages);

you'll probably want to parameterize the python interpreter, as you could have someone passing packages of a different python interpreter version to this
