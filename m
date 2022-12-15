From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Thu, 15 Dec 2022 21:51:47 +0000
Message-ID: <205526.rc1050172405@nixpkgs.nixlore.dev>
In-Reply-To: <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1050172405
X-GitHub-Login: veehaitch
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
> +          rm -rf "$WORK_DIRECTORY/*"

As far as I can tell, this won't delete hidden dot files. Apart from that, the shell won't glob the `*` inside the quotes.

```suggestion
          ${pkgs.findutils}/bin/find "$WORK_DIRECTORY" -mindepth 1 -delete
```
