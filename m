From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 10:56:26 +0000
Message-ID: <228422.rc1182395195@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1181083580@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1181083580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182395195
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

The code block has been updated in the meantime, ptal.
