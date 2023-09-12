From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:10:06 +0000
Message-ID: <254647.rc1323651371@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323588794@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323588794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323651371
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +        };
> +        environmentFiles = mkOption {
> +          default = [];
> +          type = types.listOf types.path;
> +          example = [ "/run/secrets/network-manager.env" ];
> +          description = lib.mdDoc ''
> +            Files to load as environment file. Environment variables from this file
> +            will be substituted into the static configuration file using envsubst.

Sure, I just followed @999eagle 's example in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/traefik.nix
