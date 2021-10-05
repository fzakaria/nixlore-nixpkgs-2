From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 05 Oct 2021 15:11:11 +0000
Message-ID: <124435.rc722342512@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc701223074@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc701223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r722342512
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

If the currently requested change can be introduced without breaking backwards compatibility, that's fine for me too.
