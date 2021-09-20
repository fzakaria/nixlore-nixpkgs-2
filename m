From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: update maintainer script for merging and opening PR to also upload package versions to Hackage
Date: Mon, 20 Sep 2021 01:00:57 +0000
Message-ID: <138480.rc711832977@nixpkgs.nixlore.dev>
In-Reply-To: <138480.patch.64511038ff92@nixpkgs.nixlore.dev>
References: <138480@nixpkgs.nixlore.dev> <138480.patch.64511038ff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138480#discussion_r711832977
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
> @@ -19,3 +19,4 @@ package_list="$(nix-build -A haskell.package-list)/nixos-hackage-packages.csv"
>  username=$(grep "^username:" ~/.cabal/config | sed "s/^username: //")
>  password_command=$(grep "^password-command:" ~/.cabal/config | sed "s/^password-command: //")
>  curl -u "$username:$($password_command | head -n1)" --digest -H "Content-type: text/csv" -T "$package_list" http://hackage.haskell.org/distro/NixOS/packages.csv
> +echo

If this `curl` command succeeds, it returns `OK!` without an ending newline.  Adding an `echo` here makes sure an ending newline is added.

Without adding this `echo`, the output from `merge-and-open-pr.sh` gets slightly messed up since there is no newline.
