From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:10:18 +0000
Message-ID: <228422.rc1182688943@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182688943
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

We should assert this as well IMHO

```suggestion
      mkRunnerService = name: instance:
        let
          usesContainers = hasInfix "docker://" instance.labels;
          usesDocker = usesContainers && config.virtualisation.docker.enable;
          usesPodman = usesContainers && config.virtualisation.podman.enable;
        in
        nameValuePair "gitea-runner-${escapeSystemdPath name}" {
```
