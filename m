From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:31:13 +0000
Message-ID: <228422.rc1182714499@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1182681835@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1182681835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182714499
X-GitHub-Login: mweinelt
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

> The downside is, that we might have to bump this value on unstable from time to time when pkgs.gitea-actions-runner updates.

Not a fan. Would really appreciate not having to migrate versions all the time. That's why my example contained only rolling or unversioned labels.
