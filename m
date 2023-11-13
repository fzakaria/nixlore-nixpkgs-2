From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 03:03:45 +0000
Message-ID: <233648.rc1390583791@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390583791
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +        isSystemUser = true;
> +        group = "slskd";
> +      };
> +      groups.slskd = {};
> +    };
> +
> +    # Reverse proxy configuration
> +    services.nginx.enable = true;

The nginx configuration here seems very problematic: even if `services.slskd.nginx.enable` is false, the vhost will be created and an ACME cert attempted! These vhost settings should probably be `mkDefault` or maybe `mkForce` so that users can override them, and ACME support should definitely be an option disabled by default.

As is I cannot enable this module without unintentionally generating a new unwanted certificate for a vhost I am not using.
