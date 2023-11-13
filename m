From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 03:10:47 +0000
Message-ID: <233648.rc1390586563@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1390583791@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1390583791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390586563
X-GitHub-Login: getchoo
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

[dolibarr](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/dolibarr.nix#L137) has a nice way of handling nginx options that could probably fit here. values like `forceSSL` and `enableACME` can also be set to true by default, similar to the current implementation - just with a better way of changing these options
