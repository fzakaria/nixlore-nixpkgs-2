From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Sat, 29 Apr 2023 14:08:09 +0000
Message-ID: <228422.rc1181083580@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1181083580
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,175 @@
> [...]
> +  usesContainers = any (instance:
> +    # the default label set includes ubuntu containers
> +    instance.labels == [] ||
> +    # explicit container usage
> +    (any (label: hasInfix label "docker://") instance.labels));
> +
> +  usesDocker = usesContainers && config.virtualisation.docker.enable;
> +  usesPodman = usesContainers && config.virtualisation.podman.enable;

Taking the labels into account now. The default labels that are used, when none are passed, are:
- ubuntu-latest
- ubuntu-22.04
- ubuntu-20.04
- ubuntu-18.04

any iiuc they all depend on containers.
