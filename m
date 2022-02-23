From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 15:40:50 +0000
Message-ID: <161521.rc813028659@nixpkgs.nixlore.dev>
In-Reply-To: <161521.r891271702@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.r891271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813028659
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin4.nix b/nixos/modules/services/admin/pgadmin4.nix
> @@ -0,0 +1,106 @@
> [...]
> +      SERVER_MODE = true;
> +    } // (optionalAttrs cfg.openFirewall {
> +      DEFAULT_SERVER = mkDefault "::";
> +    });
> +
> +    services.postgresql = {
> +
> +    };

do we need that here? pgAdmin can be uised w/o a (locally) running postgres Server and connect to remote instances
