From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 15:43:01 +0000
Message-ID: <186963.c1219649219@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219649219
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, wait, no, it looks like that wifi driver *is* being loaded in stage 1, based on your log.

```
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/1
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.Apple Inc.-MacBookPro12,1.bin failed with error -2
Aug 16 15:59:24 nixos-macbook kernel: brcmfmac 0000:03:00.0: Direct firmware load for brcm/brcmfmac43602-pcie.bin failed with error -2
```

Just because the hostname has switched to `nixos-macbook` doesn't mean you're in stage 2. All the log messages around it are stage 1 things, so I'm fairly confident this is stage 1. Which makes it especially weird, because any necessary firmware should be included in stage 1: https://github.com/NixOS/nixpkgs/blob/facd025b944491292dc6cd83a9dbc9e9c847d4cc/nixos/modules/system/boot/systemd/initrd.nix#L360

Can you eval the `config.boot.initrd.kernelModules` and `config.boot.initrd.availableKernelModules` options?
