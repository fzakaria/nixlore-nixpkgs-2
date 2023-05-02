From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:35:53 +0000
Message-ID: <228422.rc1182720113@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1182688943@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1182688943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182720113
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,176 @@
> [...]
> +    in  [ {
> +      assertion = any tokenXorTokenFile (attrValues cfg.instances);
> +      message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
> +    } ];
> +
> +    systemd.services = let
> +      mkRunnerService = name: instance:
> +        nameValuePair "gitea-runner-${escapeSystemdPath name}" {

Oops, sorry.

I think it would make sense to actually assert `config.virtualisation.docker.enable` and `config.virtualisation.podman.enable` when `usesContainers = true`.

Currently, an instance using the default labels (either empty, or from my suggestion) is unable to start and crashes with
```
Error: cannot ping the docker daemon, does it running? Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
```

Asserting `config.virtualisation.docker.enable || config.virtualisation.podman.enable` when `usesContainers = true` would move this error from runtime to eval.

Hope this makes a bit more sense now :)
