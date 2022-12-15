From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Thu, 15 Dec 2022 21:46:45 +0000
Message-ID: <205526.rc1050169053@nixpkgs.nixlore.dev>
In-Reply-To: <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1050169053
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -170,4 +170,14 @@ with lib;
>      default = null;
>      defaultText = literalExpression "username";
>    };
> +
> +  workDir = mkOption {
> +    type = types.nullOr types.str;
> +    description = lib.mdDoc ''
> +      Working directory, used for repository checkouts.

Just a suggestion for some additional information:

```suggestion
      Working directory, available as `$GITHUB_WORKSPACE` during workflow runs and used as a default for [repository checkouts](https://github.com/actions/checkout). The service cleans this directory on every service start.
```

Maybe it's also worth mentioning that the `github-runner` user needs permission to access this directory.
