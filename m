From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve jupyter service
Date: Wed, 01 Jul 2020 12:43:51 +0000
Message-ID: <91895.rc448336625@nixpkgs.nixlore.dev>
In-Reply-To: <91895.patch.80a7a4295a72@nixpkgs.nixlore.dev>
References: <91895@nixpkgs.nixlore.dev> <91895.patch.80a7a4295a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91895#discussion_r448336625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -37,6 +38,27 @@ in {
> [...]
> +      # saving a rebuild.
> +      default = pkgs.python3.pkgs.notebook;
> +      description = ''
> +        Jupyter package to use.
> +      '';
> +    };
> +
> +    useJupyterLab = mkOption {

This is not sufficiently flexible. When a 3rd tool comes, what then? Better to configure the executable name.
