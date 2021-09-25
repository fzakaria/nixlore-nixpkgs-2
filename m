From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 25 Sep 2021 15:03:15 +0000
Message-ID: <119638.rc716052753@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc675471444@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc675471444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r716052753
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -547,21 +560,32 @@ in {
> [...]
> +
> +            #Install extra apps
> +            '' +
> +            builtins.concatStringsSep "\n" (
> +              lib.mapAttrsToList
> +                (name: target:
> +                  "ln -sf   ${target} ${cfg.home}/nix-apps/${name}")
> +                cfg.extraApps) +

I did it with [`linkFarm`](https://github.com/NixOS/nixpkgs/blob/4be93515614857491efe5ec00eba8105b893cce3/pkgs/build-support/trivial-builders.nix#L360) instead. `buildEnv` joined the contents of the apps in one folder
