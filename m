From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Accept only one argument
Date: Wed, 08 Jun 2022 02:44:17 +0000
Message-ID: <176456.rc891863929@nixpkgs.nixlore.dev>
In-Reply-To: <176456.patch.7a0549387ba0@nixpkgs.nixlore.dev>
References: <176456@nixpkgs.nixlore.dev> <176456.patch.7a0549387ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176456#discussion_r891863929
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -49,6 +49,7 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        switch|boot|test|build|edit|dry-build|dry-run|dry-activate|build-vm|build-vm-with-bootloader)
>          if [ "$i" = dry-run ]; then i=dry-build; fi
> +        if [ -n "$action" ]; then showSyntax; fi

`action` is zero-initialised in line 24 and holds exactly one argument.

In this `getopt` like loop, positional arguments (`switch`, `boot`, etc.) are parsed together with flags (`--help`, etc.) and the code only saves the last argument given.

So consider the first time hitting this case:  `action` is still empty and will be set to the intended action below.
If users errorneously specify a second argument (which is invalid according to nixos-rebuild(1) SYNOPSIS), this case is hit again, but `action` is not empty and the old action gets overwritten.

One could hoist mandatory action parsing before optional flags parsing but the way `nixos-rebuild` works, the check would practically be the same.
