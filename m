From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 13:48:42 +0000
Message-ID: <219906.rc1127888807@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127278079@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127278079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127888807
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,78 @@
> [...]
> +          ''
> +            {
> +              WOODPECKER_AGENT_SECRET="your-shared-secret-goes-here";
> +              WOODPECKER_SERVER="localhost:9000";
> +              WOODPECKER_BACKEND="docker";
> +              DOCKER_HOST = "unix:///run/user/0/podman/podman.sock";
> +            }
> +          '';

Maybe I'm misunderstanding something but sops for example can save values in a file that are encrypted and get decrypeted with an age or ssh key when build the config. there is also other secret management tools, but they would still be secret then even when stored together with other config?
