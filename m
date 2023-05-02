From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:07:26 +0000
Message-ID: <228422.rc1182685378@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182685378
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,176 @@
> [...]
> +    # the default label set includes ubuntu containers
> +    instance.labels == [] ||
> +    # explicit container usage
> +    (any (label: hasInfix label "docker://") instance.labels)
> +  ) cfg.instances;
> +
> +  usesDocker = usesContainers && config.virtualisation.docker.enable;
> +  usesPodman = usesContainers && config.virtualisation.podman.enable;

```suggestion
```

This is the wrong scope.
See suggestion below.

 PS: This version doesn't even eval because `instance.labels` is a string (due to the `apply = ","` in the option.
