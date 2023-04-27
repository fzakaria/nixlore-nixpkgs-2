From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Thu, 27 Apr 2023 11:44:58 +0000
Message-ID: <228422.rc1179029773@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1179026136@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1179026136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1179029773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +          token = mkOption {
> +            type = nullOr str;
> +            default = null;
> +            description = lib.mdDoc ''
> +              Plain token to register at the configured Gitea/Forgejo instance.
> +            '';
> +          };

The token is single use, so I consider this a convenience option. Not everyone pushes their config to a public git, before deploying it.
