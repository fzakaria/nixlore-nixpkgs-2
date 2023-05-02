From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 16:04:17 +0000
Message-ID: <228422.rc1182754383@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1182681835@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1182681835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182754383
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

> I think this is much better, as it is much clearer, allows for stable default in the stable channel and makes assertions easier.

Right now we use `instance.labels` but don't specify a default. This means users will have to consider the example and make up their mind. I think this is better than providing opinionated defaults or relying on upstream's defaults.

Sure, you can give an empty list, but then your warranty is void.
