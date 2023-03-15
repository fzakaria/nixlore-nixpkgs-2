From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: increase compatiblity range (to linux 6.2)
Date: Wed, 15 Mar 2023 10:07:41 +0000
Message-ID: <220882.c1469715725@nixpkgs.nixlore.dev>
In-Reply-To: <220882@nixpkgs.nixlore.dev>
References: <220882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220882#issuecomment-1469715725
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break evaluation on my system. Reverting this change fixes it again.
> 
> ```
> ─[~/.homesick/repos/dotfiles]─[update_flake_lock]
> ─ % nixos-rebuild build --flake .#eve
> uilding the system configuration...
> rror: value is null while a set was expected
> 
>       at /nix/store/rmf0661grv823qryz43kglr0xpdxg58q-source/pkgs/os-specific/linux/zfs/default.nix:245:10:
> 
>          244|     latestCompatibleLinuxPackages =
>          245|       if kernel.stdenv.isx86_64
>             |          ^
>          246|       then linuxPackages_6_2
> use '--show-trace' to show detailed location information)
> ```

I can reproduce that with `nixosTests.zfs.unstable`, will open a fix as soon as possible.
