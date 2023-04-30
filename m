From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Sun, 30 Apr 2023 05:28:35 +0000
Message-ID: <227947.c1528942890@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1528942890
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on my RockPro64 and ran into two problems caused by the switch from "distro boot" to "standard boot". First, I had my environment saved to SPI flash, so it was still trying to use the distro boot scripts, but these failed because many commands are not available. I fixed this by resetting the environment, but then boot failed with the following error:
```
** Booting bootflow 'mmc@fe330000.bootdev.part_3' with distro
------------------------------------------------------------
1:      NixOS - Default
2:      NixOS - Configuration 90 (2023-03-28 16:58 - 23.05.20230323.3f8507e)
3:      NixOS - Configuration 89 (2023-01-20 17:36 - 23.05.20221230.bb40baa)
4:      NixOS - Configuration 88 (2023-01-20 17:11 - 23.05.20221230.bb40baa)
5:      NixOS - Configuration 87 (2022-11-21 18:27 - 22.11.20221105.44f307d)
Enter choice: 1:        NixOS - Default
Retrieving file: ../nixos/7d6gg2g0n0k9rhgfi66dbxmgq8ymkxgg-linux-6.1.20-Image
Skipping nixos-default for failure retrieving kernel
2:      NixOS - Configuration 90 (2023-03-28 16:58 - 23.05.20230323.3f8507e)
Retrieving file: ../nixos/7d6gg2g0n0k9rhgfi66dbxmgq8ymkxgg-linux-6.1.20-Image
Skipping nixos-90 for failure retrieving kernel
3:      NixOS - Configuration 89 (2023-01-20 17:36 - 23.05.20221230.bb40baa)
Retrieving file: ../nixos/45dpaa13gqvh8p13xbrbp3rx6k7rjb25-linux-6.0.15-Image
Skipping nixos-89 for failure retrieving kernel
4:      NixOS - Configuration 88 (2023-01-20 17:11 - 23.05.20221230.bb40baa)
Retrieving file: ../nixos/45dpaa13gqvh8p13xbrbp3rx6k7rjb25-linux-6.0.15-Image
Skipping nixos-88 for failure retrieving kernel
5:      NixOS - Configuration 87 (2022-11-21 18:27 - 22.11.20221105.44f307d)
Retrieving file: ../nixos/jn68515lk8x1qqq0sm3xrzldbh70mik6-linux-5.15.76-Image
Skipping nixos-87 for failure retrieving kernel
Boot failed (err=-14)
```

It boots successfully if I edit `extlinux.conf` to use absolute rather than relative paths.
