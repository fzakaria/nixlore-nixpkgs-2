From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: enable login and fix journal logging
Date: Wed, 10 Mar 2021 06:07:29 +0000
Message-ID: <115615.rc591087557@nixpkgs.nixlore.dev>
In-Reply-To: <115615.rc590826187@nixpkgs.nixlore.dev>
References: <115615@nixpkgs.nixlore.dev> <115615.rc590826187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115615#discussion_r591087557
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -31,6 +31,30 @@ let
> [...]
> +            example = "/etc/nixos/dockerhub-password.txt";
> +          };
> +
> +          registry = mkOption {
> +            type = with types; nullOr str;
> +            default = null;
> +            description = "Registry where to login to.";
> +            example = "https://docker.pkg.github.com";

This is an example, so yes it could be dockerhub or gcr.io or whatever docker registry you like.
