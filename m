From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/envfs: use configured environment.usrbinenv and environment.binsh, add extraFallbackPath options
Date: Wed, 08 Feb 2023 14:28:44 +0000
Message-ID: <213601.rc1100215485@nixpkgs.nixlore.dev>
In-Reply-To: <213601.rc1100214227@nixpkgs.nixlore.dev>
References: <213601@nixpkgs.nixlore.dev> <213601.rc1100214227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213601#discussion_r1100215485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -31,11 +31,19 @@ in {
> [...]
> +
>        package = lib.mkOption {
>          type = lib.types.package;
> -        description = lib.mdDoc "Which package to use for the envfs.";
>          default = pkgs.envfs;
>          defaultText = lib.literalExpression "pkgs.envfs";
> +        description = lib.mdDoc "Which package to use for the envfs.";
> +      };

and have a default value in `config = {};` or in the option.
