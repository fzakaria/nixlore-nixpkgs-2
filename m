From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Sun, 23 May 2021 00:54:25 +0000
Message-ID: <123720.rc637468865@nixpkgs.nixlore.dev>
In-Reply-To: <123720.rc637043835@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.rc637043835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r637468865
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -501,7 +510,7 @@ else # [ -n "$rollback" ]
>          )
>          pathToConfig="$profile"-${systemNumber}-link
>          if [ -z "$targetHost" ]; then
> -            ln -sT "$pathToConfig" ./result
> +            ln -sfT "$pathToConfig" ./result

The issue with `ln -f` is that it overwrites all types of files, while Nix only overwrites symlinks to make sure it doesn't delete any important data.

I reverted the change, maybe this can be improved in a future PR.
