From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 13:28:58 +0000
Message-ID: <219906.rc1127856832@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127278079@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127278079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127856832
X-GitHub-Login: pennae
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

it might make sense to add a dedicated option for the secret file. that could work nicely with LoadCredential and cause a build error if unset. (does it make sense to run woodpecker without an agent secret, at all?)
