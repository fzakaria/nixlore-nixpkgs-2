From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Wed, 13 Apr 2022 09:37:03 +0000
Message-ID: <168194.rc849284457@nixpkgs.nixlore.dev>
In-Reply-To: <168194.rc847303696@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.rc847303696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r849284457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -194,6 +194,21 @@ rec {
>        (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
>      '';
>  
> +  /* Remove packages of packagesToRemove from packages, based on their names

> wouldn't it make more sense to just specify a list of names instead of a list which gets implicitly mapped to gather the names to remove, and make the mapping, if any happens, explicit in the end user code?

No because if a new package gets added everyone would need to change their configs. This way it is easier if you just want to remove one package without rebuilding the world.

> imo the name does not fit perfectly, because it doesn't take a list of strings, but a list of derivations, even tho it only uses the names..

It wouldn't work with strings when a package gets updated to an unstable version. You would need to include `package` and `package-unstable`.

> Or split it into two functions, one which just takes a list of names, and another one which adds the terrible obscure glue to first map derivations to their names.

Feel free to open a PR for that.
