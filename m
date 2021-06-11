From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Fri, 11 Jun 2021 20:21:07 +0000
Message-ID: <126615.c859877187@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615#issuecomment-859877187
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I have not seen that. That's VERY fresh. It would fit with the timeout errors I was getting when I tried putting them `initrd`:
```
[    3.677351] rockchip-pcie f8000000.pcie: PCIe link training gen1 timeout!
```
It targets the same module, but it's not exactly the same part of the code that causes the timeout:
https://github.com/torvalds/linux/blob/v5.11/drivers/pci/controller/pcie-rockchip-host.c#L332-L339

I will try to use the patch with modules added to the `initrd` image and report back. Thanks for pointing it out!
