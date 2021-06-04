From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 04 Jun 2021 18:58:57 +0000
Message-ID: <124435.rc645788650@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641516140@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641516140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r645788650
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,233 @@
> [...]
> +          StateDirectory = "matrix-conduit";
> +          ExecStart = "${cfg.package}/bin/conduit";
> +          Restart = "on-failure";
> +          RestartSec = 10;
> +          StartLimitBurst = 5;
> +        };
> +      };
> +      services.nginx = mkIf cfg.nginx.enable {

I now assert that that no port is being set. Other than that I don't see any harm in including it. If it doesn't do what the user has in mind with conduit, they can simply not enable the nginx part.
