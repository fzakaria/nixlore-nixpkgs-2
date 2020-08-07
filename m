From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 17:34:26 +0000
Message-ID: <94783.rc467176874@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc466376276@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc466376276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467176874
X-GitHub-Login: costrouc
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

Fixed. I have provided the `jupyterhubEnv` option. Having this option configurable will give a lot of flexibility on the hub which is required for more complex setups where we need to authentication with oauth or use kubernetes as a spawner. I have done my best to minimize the number of configuration options.
