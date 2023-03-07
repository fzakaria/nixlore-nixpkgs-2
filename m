From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 13:53:46 +0000
Message-ID: <219906.rc1127896434@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127278079@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127278079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127896434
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

it doesn't matter where and how the secret is stored if nix can see the plain text, because that plain text *will* be in the store in a world-readable location once nix has seen it. only if the secret is decrypted on the machine that uses it, *after* the config has been built, is it in any way secret. and doing so requires usage of files.
