From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 09:50:07 +0000
Message-ID: <219906.rc1127608535@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127248625@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127248625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127608535
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,82 @@
> [...]
> +          User = cfg.user;
> +          WorkingDirectory = cfg.stateDir;
> +          ExecStart = "${pkgs.woodpecker-server}/bin/woodpecker-server";
> +          Restart = "on-failure";
> +          RestartSec = 120;
> +        };
> +        environment = {
> +        } // cfg.environment;

could you elaborate a bit why you would want to change it? Is there some convention or officially preferred way somewhere?
