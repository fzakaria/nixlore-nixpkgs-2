From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Wed, 17 Aug 2022 09:49:48 +0000
Message-ID: <152160.rc947704532@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.4016f19ce643@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.4016f19ce643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r947704532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,378 @@
> [...]
> +            ${cfg.package}/bin/funkwhale createsuperuser --noinput
> +            touch "$STATE_DIRECTORY/.${cfg.superUserName}_created"
> +          fi
> +        '';
> +        serviceConfig = {
> +          Type = "oneshot";
> +        } // commonServiceConfig;
> +      } // commonUnitConfig;

I'd imagine we could replace this with a single lib.recursiveUpdate
