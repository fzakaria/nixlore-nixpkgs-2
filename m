From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Sat, 06 May 2023 15:15:01 +0000
Message-ID: <228422.rc1186710053@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1186707644@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1186707644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1186710053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,211 @@
> [...]
> +          };
> +          path = with pkgs; [
> +            coreutils
> +          ] ++ lib.optionals wantsHost [
> +            # Existing actions generally require bash and/or nodejs
> +            bash
> +            nodejs
> +          ];

Covered by introducing `hostPackages` for each instance. Includes `nodejs`, `bash` and `gitMinimal` for now, but can be extended here in nixpkgs, when there is a common use case, and downstream when there isn't.
