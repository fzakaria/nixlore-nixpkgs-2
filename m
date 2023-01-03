From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Tue, 03 Jan 2023 23:27:01 +0000
Message-ID: <205526.rc1061032247@nixpkgs.nixlore.dev>
In-Reply-To: <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.patch.307730fb726f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1061032247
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
> +          ${pkgs.findutils}/bin/find "$WORK_DIRECTORY" -mindepth 1 -delete

We need to pass the `-H` option for the case that `$WORK_DIRECTORY` is a symlink. Otherwise, the directory won't be cleaned causing the script to fail in the following steps:

```suggestion
          ${pkgs.findutils}/bin/find -H "$WORK_DIRECTORY" -mindepth 1 -delete
```

Note that the flag will instruct `find` only to follow symlinks for the given `"$WORK_DIRECTORY"` argument, not for any symlinks within that directory. For details, see _find(1)_.
