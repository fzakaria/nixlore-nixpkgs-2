From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Thu, 27 Apr 2023 11:46:25 +0000
Message-ID: <228422.rc1179031117@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1179027752@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1179027752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1179031117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,154 @@
> [...]
> +    } ];
> +
> +    systemd.services = let
> +      mkRunnerService = name: instance:
> +        nameValuePair "gitea-runner-${escapeSystemdPath name}" {
> +          inherit (instance) enable;
> +          description = "Gitea Actions Runner";
> +          after = [

Probably after `docker.service` or `podman.service` will do. The runner itself, I was told, is otherwise resilient against network interruptions.
