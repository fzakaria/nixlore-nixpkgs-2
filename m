From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:13:09 +0000
Message-ID: <161788.c1097479717@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097479717
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * (@davidak) My system had a GPT partitioning scheme, FAT32 boot partition, bcachefs nixos root, swap. I bootet Installer in BIOS mode, choose "Install alongside", shrink swap to use free space for NixOS install. The installer was not able to install GRUB. Install failed (http://termbin.com/366q)

When choosing partitions, there's an option on the bottom of where to install the bootloader. What did you choose in this case? It looks like it tried to install on `/dev/nvme0n1` instead of `/dev/nvme0n1p1` or equivalent, which is not possible on GPT drives.
