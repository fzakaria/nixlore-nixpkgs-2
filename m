From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Sat, 01 Jan 2022 12:21:42 +0000
Message-ID: <150491.c1003551730@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1003551730
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed an issue on systemd-boot with secureboot, when signing `systemd-bootx64.efi` with sbsign, the following warning is yielded, and the resulting binary cannot boot on my laptop.
> 
> ```
> warning: gap in section table:
>     .text   : 0x00000400 - 0x00012c00,
>     /4      : 0x00012cc0 - 0x00013ec0,
> warning: gap in section table:
>     /4      : 0x00012cc0 - 0x00013ec0,
>     .sbat   : 0x00013e00 - 0x00014000,
> warning: gap in section table:
>     .sbat   : 0x00013e00 - 0x00014000,
>     .osrel  : 0x00014100 - 0x00014300,
> warning: gap in section table:
>     .osrel  : 0x00014100 - 0x00014300,
>     .sdmagic: 0x00014340 - 0x00014540,
> warning: gap in section table:
>     .sdmagic: 0x00014340 - 0x00014540,
>     .reloc  : 0x00014600 - 0x00014800,
> gaps in the section table may result in different checksums
> ```
> 
> Not reproducible on systemd 249, but on binaries from Archlinux, likely an upstream issue. [systemd/systemd#21264](https://github.com/systemd/systemd/pull/21264) looks suspicious.

I can confirm that now. I've properly signed secure boot files (as far as I can tell) but it doesn't boot unless I disable secure boot :(

Do you mind opening an upstream bug report? If so, please CC me on it and feel free to link to this thread.
