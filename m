From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 01:31:33 +0000
Message-ID: <219906.rc1127248859@nixpkgs.nixlore.dev>
In-Reply-To: <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127248859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,78 @@
> [...]
> +          User = cfg.user;
> +          WorkingDirectory = cfg.stateDir;
> +          ExecStart = "${pkgs.woodpecker-agent}/bin/woodpecker-agent";
> +          Restart = "on-failure";
> +          RestartSec = 120;
> +        };
> +        environment = {
> +        } // cfg.environment;

```suggestion
        inherit (cfg) environment;
```
