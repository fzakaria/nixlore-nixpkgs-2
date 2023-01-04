From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 04 Jan 2023 03:54:38 +0000
Message-ID: <205526.rc1061117061@nixpkgs.nixlore.dev>
In-Reply-To: <205526.rc1061032247@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.rc1061032247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1061117061
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -153,18 +157,21 @@ with lib;
>              ln -s '${newConfigPath}' "${currentConfigPath}"
>            fi
>          '';
> -        setupRuntimeDir = writeScript "setup-runtime-dirs" ''
> +        setupWorkDir = writeScript "setup-work-dirs" ''
> +          # Cleanup previous service
> +          ${pkgs.findutils}/bin/find "$WORK_DIRECTORY" -mindepth 1 -delete

Good catch, thanks!
