From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dduper (fast deduplication for btrfs // 22.11 channel)
Date: Fri, 17 Mar 2023 06:56:13 +0000
Message-ID: <220681.c1473265475@nixpkgs.nixlore.dev>
In-Reply-To: <220681@nixpkgs.nixlore.dev>
References: <220681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220681#issuecomment-1473265475
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thesola10 many thanks for update, but current 22.11 still doesn't build (local channels updated to current):
```
> nixos-rebuild -Q switch
building Nix...
building the system configuration...
these 14 derivations will be built:
  /nix/store/i25awg5vs0ziy0b01n09xyhcf0vfslfj-btrfs-progs-6.0.1.drv
  /nix/store/scxcgk2a3z3jb1s4ydp0b70wdbwqyvyh-python3-3.10.9-env.drv
  /nix/store/d4ybyfp2x0x9prhyxnra0q1y19zkvxds-dduper-0.04.drv
  /nix/store/yvjwyppxhz3f9wzb7bdmk4r3m8cynk3y-system-path.drv
  /nix/store/2l0bkv0mamrij0rb770fxc2fry3kkaym-unit-polkit.service.drv
  /nix/store/a3mx3i4sbabdafiia9by0w2yjd1rl905-unit-systemd-fsck-.service.drv
  /nix/store/cx82yk03alq8l04nvmgcf4ixhl05yk21-unit-accounts-daemon.service.drv
  /nix/store/clalydsadlp0zcwnp2hp3n91gc2y4n0a-dbus-1.drv
  /nix/store/pakgaq98pp190b1gs0liz5y6rm0naam0-unit-dbus.service.drv
  /nix/store/6garm81cfr8q93jayibfqx4x1n5iv6g5-system-units.drv
  /nix/store/f8fqdqgzh0h00avpwgi85szmihy8nqjg-unit-dbus.service.drv
  /nix/store/v9ilq86kx6ham9bw0g5wgjvslf0isz0v-user-units.drv
  /nix/store/qk3iycvg37c8g6prnijx65q13hj72pfg-etc.drv
  /nix/store/94akh1w50spahlikjinxcwg0mp18jkx0-nixos-system-net-22.11.3184.9b8e5abb183.drv
building '/nix/store/scxcgk2a3z3jb1s4ydp0b70wdbwqyvyh-python3-3.10.9-env.drv'...
building '/nix/store/i25awg5vs0ziy0b01n09xyhcf0vfslfj-btrfs-progs-6.0.1.drv'...
error: builder for '/nix/store/i25awg5vs0ziy0b01n09xyhcf0vfslfj-btrfs-progs-6.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > applying patch /nix/store/gjhhppksyzqmkdk3x2qc9ymrg6z50izs-0001-Print-csum-for-a-given-file-on-stdout.patch
       > patching file Makefile
       > Hunk #1 FAILED at 157.
       > 1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
       > patching file cmds/commands.h
       > Hunk #1 succeeded at 139 with fuzz 2 (offset -1 lines).
       > patching file cmds/inspect.c
       > Hunk #1 succeeded at 698 (offset 2 lines).
       > patching file cmds/inspect-dump-csum.c
       For full logs, run 'nix log /nix/store/i25awg5vs0ziy0b01n09xyhcf0vfslfj-btrfs-progs-6.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/d4ybyfp2x0x9prhyxnra0q1y19zkvxds-dduper-0.04.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yvjwyppxhz3f9wzb7bdmk4r3m8cynk3y-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/94akh1w50spahlikjinxcwg0mp18jkx0-nixos-system-net-22.11.3184.9b8e5abb183.drv' failed to build
```

I think the [reason](https://github.com/Thesola10/nixpkgs/blob/nixos-22.11/pkgs/tools/filesystems/dduper/default.nix) might be this strange sha256 crc:
```
name = "0001-Print-csum-for-a-given-file-on-stdout.patch";
url = "https://raw.githubusercontent.com/Lakshmipathi/dduper/5416ebd5b98ed0b1e463fc088408770e51a74f9c/patch/btrfs-progs-v5.18/0001-Print-csum-for-a-given-file-on-stdout.patch";
sha256 = "sha256-SnDiIAI/TInhAZqK+8RGDwF8ikcAHWueYaygNBO8dAc=";
```

For comparsion:
```
> sha256sum 0001-Print-csum-for-a-given-file-on-stdout.patch 
cdc7878901fab45cadb8fa7b5149ef05074b75f04e70e97b36fb41a1cdea6260  0001-Print-csum-for-a-given-file-on-stdout.patch
```

Thanks!

```
> nix log /nix/store/i25awg5vs0ziy0b01n09xyhcf0vfslfj-btrfs-progs-6.0.1.drv --extra-experimental-features nix-command
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wyvf20yybrz9vvjmw3fbqpvc0nzb46ar-btrfs-progs-v6.0.1.tar.xz
source root is btrfs-progs-v6.0.1
setting SOURCE_DATE_EPOCH to timestamp 1667590324 of file btrfs-progs-v6.0.1/config/install-sh
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/gjhhppksyzqmkdk3x2qc9ymrg6z50izs-0001-Print-csum-for-a-given-file-on-stdout.patch
patching file Makefile
Hunk #1 FAILED at 157.
1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
patching file cmds/commands.h
Hunk #1 succeeded at 139 with fuzz 2 (offset -1 lines).
patching file cmds/inspect.c
Hunk #1 succeeded at 698 (offset 2 lines).
patching file cmds/inspect-dump-csum.c
```
