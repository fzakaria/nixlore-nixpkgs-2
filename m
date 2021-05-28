From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 13:27:25 +0000
Message-ID: <124435.rc641548315@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641516140@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641516140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641548315
X-GitHub-Login: piegamesde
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

It makes a lot of subtle assumptions about how the server setup looks like (see my other comment for one example). Especially, it assumes a setup that serves Conduit on the full domain name together with a `.well-known`.
