From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Thu, 15 Dec 2022 21:37:54 +0000
Message-ID: <205526.rc1050163015@nixpkgs.nixlore.dev>
In-Reply-To: <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1050163015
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

```suggestion
    type = with types; nullOr path;
```
