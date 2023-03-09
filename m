From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Thu, 09 Mar 2023 02:51:02 +0000
Message-ID: <219906.rc1130334582@nixpkgs.nixlore.dev>
In-Reply-To: <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1130334582
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +          ''
> +            {
> +              WOODPECKER_SERVER = "localhost:9000";
> +              WOODPECKER_BACKEND = "docker";
> +              DOCKER_HOST = "unix:///run/podman/podman.sock";
> +            }
> +          '';
> +          description = lib.mdDoc "woodpecker-agent config envrionment variables, for other options read the [documentation](https://woodpecker-ci.org/docs/administration/agent-config)";

```suggestion
        example = literalExpression ''
          {
            WOODPECKER_SERVER = "localhost:9000";
            WOODPECKER_BACKEND = "docker";
            DOCKER_HOST = "unix:///run/podman/podman.sock";
          }
        '';
        description = lib.mdDoc "woodpecker-agent config envrionment variables, for other options read the [documentation](https://woodpecker-ci.org/docs/administration/agent-config)";
```
