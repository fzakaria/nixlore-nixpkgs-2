From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Sat, 07 Aug 2021 23:36:14 +0000
Message-ID: <132319.rc684690079@nixpkgs.nixlore.dev>
In-Reply-To: <132319.rc680940699@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.rc680940699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r684690079
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +          RestartSec = "30";
> +        };
> +      };
> +
> +      systemd.user.services.opensnitch-ui = {
> +        description = "opensnitch firewall UI process";
> +        wantedBy = [ "graphical-session.target" ];
> +        partOf = [ "graphical-session.target" ];

I just meant that if this is `partOf` then the graphical target is marked as failed if this one package fails. Usually we just use `wantedBy` instead for software that isn't part of the unit.
