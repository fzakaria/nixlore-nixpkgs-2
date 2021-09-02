From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Thu, 02 Sep 2021 16:49:04 +0000
Message-ID: <124435.rc701259546@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc701223074@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc701223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r701259546
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,194 @@
> [...]
> +          Restart = "on-failure";
> +          RestartSec = 10;
> +          StartLimitBurst = 5;
> +        };
> +      };
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts.${cfg.settings.global.server_name} = {

See also https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641516140
