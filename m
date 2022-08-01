From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: leave runner names as is
Date: Mon, 01 Aug 2022 11:25:22 +0000
Message-ID: <183667.rc934421708@nixpkgs.nixlore.dev>
In-Reply-To: <183667.patch.fe1c41f096ab@nixpkgs.nixlore.dev>
References: <183667@nixpkgs.nixlore.dev> <183667.patch.fe1c41f096ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183667#discussion_r934421708
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -4,14 +4,76 @@ with lib;
> [...]
> +  hashedServices = mapAttrsToList
> +    (name: service: "${name}:${hashString "md5" (unsafeDiscardStringContext (toJSON service))}")
> +     cfg.services;
>    configPath = "$HOME/.gitlab-runner/config.toml";
> +  getRunnerServices = (pkgs.writers.writePython3 "get-runner-services" {
> +    libraries = with pkgs.python3Packages; [ click ];
> +  } ''
> +    import click

we can achieve a similar friendliness with just argparse. Better not to depend on external package.
