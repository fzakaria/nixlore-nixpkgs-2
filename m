From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.haskell.package-list: init
Date: Thu, 22 Jul 2021 14:06:45 +0000
Message-ID: <131067.rc674828582@nixpkgs.nixlore.dev>
In-Reply-To: <131067.patch.264e63477da2@nixpkgs.nixlore.dev>
References: <131067@nixpkgs.nixlore.dev> <131067.patch.264e63477da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131067#discussion_r674828582
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
> @@ -0,0 +1,7 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix curl gnused -I nixpkgs=.
> +
> +package_list="$(nix-build -A haskell.package-list)/nixos-hackage-packages.csv"
> +username=$(grep "^username:" ~/.cabal/config | sed "s/^username: //")
> +password_command=$(grep "^password-command:" ~/.cabal/config | sed "s/^password-command: //")

Three things:

- Could you add a short comment what this script does to the top?

-   Also, for these `username` and `password_command` lines, could you add a quick explanation of how they should be set?  Or maybe just linking to the Cabal manual?

    On my own system I just checked this file, but it looks like I don't have anything set for `username` or `password_command`:

    ```console
    $ cat ~/.cabal/config | grep username
    -- username:
    $ cat ~/.cabal/config | grep password-command
    -- password-command:
    ```

    I imagine this is probably because I use `stack` to upload everything to Hackage.

-   Could you add some documentation about running this script to `HACKING.md`?  I'm guessing we should be running this script every time we merge `haskell-updates` into `master`?

---------------------------------------

Other than the above, this LGTM.
