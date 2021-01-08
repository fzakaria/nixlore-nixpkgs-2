From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: make check for docker-image option with machine too
Date: Fri, 08 Jan 2021 11:03:03 +0000
Message-ID: <108762.rc553880066@nixpkgs.nixlore.dev>
In-Reply-To: <108762.rc553878761@nixpkgs.nixlore.dev>
References: <108762@nixpkgs.nixlore.dev> <108762.rc553878761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108762#discussion_r553880066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -66,6 +66,12 @@ let
> [...]
>              "--debug-trace-disabled"
>              ++ map (e: "--env ${escapeShellArg e}") (mapAttrsToList (name: value: "${name}=${value}") service.environmentVariables)
> +            ++ optionals (service.executor == "docker+machine") (
> +              assert (
> +                assertMsg (service.dockerImage != null)
> +                  "dockerImage option is required for docker+machine executor (${name})");
> +              [ "--docker-image ${service.dockerImage}" ]
> +            )

How is `gitlab-runner register` reacting to extraneous args? Maybe the `--docker-*` options do not need to be under the check?
