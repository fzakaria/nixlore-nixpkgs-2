From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Thu, 01 Jun 2023 18:17:14 +0000
Message-ID: <233991.rc1213518408@nixpkgs.nixlore.dev>
In-Reply-To: <233991.rc1206033131@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev> <233991.rc1206033131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#discussion_r1213518408
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -0,0 +1,673 @@
> [...]
> +        fi
> +
> +        # migrate db
> +        ${phpPackage}/bin/php ${package}/includes/sql-schema/update.php
> +      '';
> +    };
> +
> +    programs.mtr.enable = true;

Yes, because `programs.mtr` just creates a wrapper for `mtr-packet` which is then used by `mtr` itself --> `mtr` itself has no wrapper. But I have now changed the reference to `config.programs.mtr.package` to lower the confusion.

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/programs/mtr.nix#L34
