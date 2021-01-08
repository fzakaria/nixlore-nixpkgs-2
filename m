From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: make check for docker-image option with machine too
Date: Fri, 08 Jan 2021 11:01:56 +0000
Message-ID: <108762.rc553879544@nixpkgs.nixlore.dev>
In-Reply-To: <108762.rc553878761@nixpkgs.nixlore.dev>
References: <108762@nixpkgs.nixlore.dev> <108762.rc553878761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108762#discussion_r553879544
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

Hmm, that is a good point. I actually do not know, since I am not (currently) using them.

I was surprised by the runtime error (PANIC: …), so I wanted to add the assert for docker+machine at least.
