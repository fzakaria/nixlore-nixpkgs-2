From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: restart service if exit code signals a retryable error
Date: Thu, 10 Nov 2022 11:24:58 +0000
Message-ID: <199862.rc1018980844@nixpkgs.nixlore.dev>
In-Reply-To: <199862.rc1018579035@nixpkgs.nixlore.dev>
References: <199862@nixpkgs.nixlore.dev> <199862.rc1018579035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199862#discussion_r1018980844
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -170,6 +170,9 @@ with lib;
>      # If running in ephemeral mode, restart the service on-exit (i.e., successful de-registration of the runner)
>      # to trigger a fresh registration.
>      Restart = if cfg.ephemeral then "on-success" else "no";
> +    # If the runner exits with `ReturnCode.RetryableError = 2`, always restart the service:
> +    # https://github.com/actions/runner/blob/40ed7f8/src/Runner.Common/Constants.cs#L146
> +    RestartForceExitStatus = "2";

Strictly speaking its `List[int | str]`.

Changed it to a `[ 2 ]`.
