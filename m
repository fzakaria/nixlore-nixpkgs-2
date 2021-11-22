From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Many improvements to haskell.packages.ghcHEAD
Date: Mon, 22 Nov 2021 01:45:29 +0000
Message-ID: <146381.rc753893107@nixpkgs.nixlore.dev>
In-Reply-To: <146381.patch.1d9b3c3002fc@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev> <146381.patch.1d9b3c3002fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381#discussion_r753893107
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/merge-and-open-pr.sh b/maintainers/scripts/haskell/merge-and-open-pr.sh
> @@ -86,6 +86,8 @@ echo "Updating Hackage hashes..."
>  ./maintainers/scripts/haskell/update-hackage.sh --do-commit
>  echo "Regenerating Hackage packages..."
>  ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
> +echo "Updating head.hackage..."
> +./maintainers/scripts/haskell/update-head.hackage.hs --do-commit

Maralorn raised a concern about this script possibly failing, and that being a pain when you go to actually run this `merge-and-open-pr.sh` script.

@expipiplus1 Do you have any feeling for how likely it is that `update-head.hackage.hs` fails?

If you think there is a reasonable chance it might fail, then maybe you could move this line to the bottom of this file?  That way, even if it fails, it is not a very big deal since the rest of the lines in this script were already run.
