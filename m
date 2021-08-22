From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Sun, 22 Aug 2021 07:51:18 +0000
Message-ID: <110873.rc693460355@nixpkgs.nixlore.dev>
In-Reply-To: <110873.r735541972@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.r735541972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r693460355
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -147,7 +147,10 @@ let
>          done
>  
>          # Remove tests because they add a runtime dependency on gcc
> -        rm -rf $out/share/zfs/zfs-tests
> +        # TODO(mindavi): Should we optionally remove these? How does that work?
> +        mkdir -p $zfs_tests/share/zfs/zfs-tests
> +        mv $out/share/zfs/zfs-tests/ $zfs_tests/share/zfs/
> +        cp -r $out/share/zfs/ $zfs_tests/share/

I'd introduce an `includeTests` argument and do `optionalString`s or regular old ternaries inside `${}`.

A dedicated zts output would probably be better though.
