From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 20:55:35 +0000
Message-ID: <161788.c1114332970@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114332970
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you run `efibootmgr -v` to see what it's pointing to?

```
[root@nixos:~]# efibootmgr -v
efibootmgr: command not found

[root@nixos:~]# find /nix/store/ -type d -name "*efibootmgr*"
/nix/store/wwwla45dx0wisvzp2v7hki551hq060vi-efibootmgr-17
/nix/store/cxsszs5ab9m9isa6fjirix5jnnvd84v4-nixos-22.05pre-git/nixos/pkgs/tools/system/efibootmgr

[root@nixos:~]# /nix/store/wwwla45dx0wisvzp2v7hki551hq060vi-efibootmgr-17/bin/efibootmgr -v
BootCurrent: 0000
Timeout: 1 seconds
BootOrder: 0000,0003,0001,0006,0004,0005
Boot0000* Linux Boot Manager	HD(1,GPT,7ca70a2f-78d6-be48-8089-92d50774cbb6,0x1000,0x96000)/File(\EFI\SYSTEMD\SYSTEMD-BOOTX64.EFI)
Boot0001* UEFI OS	HD(1,GPT,7ca70a2f-78d6-be48-8089-92d50774cbb6,0x1000,0x96000)/File(\EFI\BOOT\BOOTX64.EFI)..BO
Boot0003* Samsung SSD 850 EVO 500GB	BBS(HD,,0x0)..BO
Boot0004* Samsung SSD 970 EVO Plus 1TB	BBS(HD,,0x0)..BO
Boot0005* Intenso Alu Line	BBS(HD,,0x0)..BO
Boot0006* UEFI: Intenso Alu Line	PciRoot(0x0)/Pci(0x14,0x0)/USB(7,0)/CDROM(1,0x3cb8,0x34b608)..BO
```
