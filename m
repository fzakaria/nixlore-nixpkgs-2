From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Sat, 12 Jun 2021 16:33:54 +0000
Message-ID: <126615.c860077123@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615#issuecomment-860077123
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I tired the following configuration:
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_5_11;
  boot.kernelPatches = [{
    name = "v2-PCI-rockchip-Avoid-accessing-PCIe-registers-with-clocks-gated.diff";
    patch = pkgs.fetchurl {
      url = "https://patchwork.kernel.org/project/linux-rockchip/patch/20210608080409.1729276-1-javierm@redhat.com/raw/";
      sha256 = "0057gmjj5glbkabyi5jgnd8r9dhnsb7mkc6nbyxnv6a0rh69yx4n";
    };
  }];
  boot.initrd.kernelModules = [ "pcie-rockchip-host" "phy-rockchip-pcie" ];
}
```
And it fails to boot, and I see the same error in kernel logs:
```
[    3.694422] rockchip-pcie f8000000.pcie: PCIe link training gen1 timeout!
```
So no, it doesn't seem like that patch fixes it.
