From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Thu, 06 Aug 2020 12:29:20 +0000
Message-ID: <94783.rc466376276@nixpkgs.nixlore.dev>
In-Reply-To: <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r466376276
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Extra contents appended to the jupyterhub configuration
> +      '';
> +    };
> +
> +    packages = mkOption {

It's unlikely that users need to change this so it may not need to be public. Regardless, consider calling it `jupyterhubEnv` where the default is `python3.withPackages(ps: with ps; [ jupyterhub jupyter-systemdspawner])`. This makes clearer that the packages are of the same Python packages set.
