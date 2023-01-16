From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Mon, 16 Jan 2023 14:18:07 +0000
Message-ID: <206099.rc1071296607@nixpkgs.nixlore.dev>
In-Reply-To: <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1071296607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +      type = types.str;
> +      default = "12h";
> +      example = "Mon, 00:00:00";
> +      description = mdDoc "How often to run goeland, in systemd time format";
> +    };
> +    databaseDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/lib/goeland";

I just noticed that if this setting is changed it no longer matches the stateDirectory which will probably break the service.
