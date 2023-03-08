From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Wed, 08 Mar 2023 11:34:04 +0000
Message-ID: <219906.rc1129294514@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127248625@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127248625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1129294514
X-GitHub-Login: adamcstephens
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

This is the more idiomatic way in nixpkgs, so it's the convention. Also you don't need to merge an empty attrset with environment.
