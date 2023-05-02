From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:04:36 +0000
Message-ID: <228422.rc1182681835@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182681835
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,176 @@
> [...]
> +                "ubuntu-lts:docker//ubuntu:latest"
> +              ]
> +            '';
> +            description = lib.mdDoc ''
> +              Labels used to map jobs to their runtime environment.
> +            '';
> +            apply = concatStringsSep ",";
> +          };

Default copied from https://gitea.com/gitea/act_runner/src/commit/b49834185777fffed9e0b4d7c3b08ad82fcdbcfa/internal/app/cmd/register.go#L93-L98

I think this is much better, as it is much clearer, allows for stable default in the stable channel and makes assertions easier.

The downside is, that we might have to bump this value on unstable from time to time when `pkgs.gitea-actions-runner` updates.

Also, as far as I am aware, all docker-based runner based docker images need to have node in them to run the actual actions.

Will need to double check later.

```suggestion
          labels = mkOption {
            type = listOf str;
            example = [
              "host:host"
              "nixos:docker://nixos/nix:latest"
              "ubuntu-22.04:docker://node:16-bullseye"
            ];
            default = [
              "ubuntu-latest:docker://node:16-bullseye"
              "ubuntu-22.04:docker://node:16-bullseye"
              "ubuntu-20.04:docker://node:16-bullseye"
              "ubuntu-18.04:docker://node:16-buster"
            ];
            description = lib.mdDoc ''
              Labels used to map jobs to their runtime environment.
            '';
            apply = concatStringsSep ",";
          };
```
