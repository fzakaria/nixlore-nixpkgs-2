From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Build emacs packages on Hydra
Date: Thu, 25 Aug 2022 02:38:21 +0000
Message-ID: <188110.rc954448259@nixpkgs.nixlore.dev>
In-Reply-To: <188110.rc954430907@nixpkgs.nixlore.dev>
References: <188110@nixpkgs.nixlore.dev> <188110.rc954430907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188110#discussion_r954448259
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27007,6 +27007,9 @@ with pkgs;
>      pkgs' = pkgs;  # default pkgs used for bootstrapping the emacs package set
>    };
>  
> +  # This alias should live in aliases.nix but that would cause Hydra not to evaluate/build the packages.

No, `emacsPackages` is moved because Hydra evaluates nixpkgs with `allowAliases = false` which currently means they're not evaluated at all.
The default value for `allowAliases` is `true` so almost all users could use `emacsPackages` instead of `emacs.pkgs`, it just wasn't permitted within nixpkgs.

The better solution to this PR is probably to have a completely separate Hydra jobset for Emacs packages and move `emacsPackages` back to aliases.nix.
