From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 10:40:04 +0000
Message-ID: <219906.rc1127668714@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127278079@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127278079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127668714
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

that would make a good example to put into the textual description of the environmentFile option! if you really want to keep documentation right here that secrets have to be set somehow we'd recommend replacing the value of the secret with something that clarifies how not-secret it is (we did that in `firefox-syncserver.secrets`). it's very unfortunate that we do not have standardized secret handling procedures yet :disappointed:
