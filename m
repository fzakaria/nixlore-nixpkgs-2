From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 04 Jan 2023 03:58:43 +0000
Message-ID: <205526.rc1061118157@nixpkgs.nixlore.dev>
In-Reply-To: <205526.rc1061037409@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.rc1061037409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1061118157
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -170,4 +170,16 @@ with lib;
>      default = null;
>      defaultText = literalExpression "username";
>    };
> +
> +  workDir = mkOption {
> +    type = with types; nullOr path;

I changed it to `type = with types; nullOr str;`, the default with `null` is different for `services.github-runner` vs `services.github-runners` and I'm not sure if that can be expressed here.
