From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Mon, 05 Jul 2021 06:25:23 +0000
Message-ID: <126615.c873838781@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615#issuecomment-873838781
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tried the following patch:
https://patchwork.ozlabs.org/project/linux-pci/patch/20210421083115.30213-1-jinsiyu940203@163.com/
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_5_11;
  boot.kernelPatches = [{
    name = "PCI-rockchip-Fix-timeout-in-rockchip_pcie_host_init_port.diff";
    patch = pkgs.fetchurl {
      url = "https://patchwork.ozlabs.org/project/linux-pci/patch/20210421083115.30213-1-jinsiyu940203@163.com/raw/";
      sha256 = "0qhggf4ikdcx36lrnlri46gmhj7rvx6j88c7jzii1pb2daxg77cy";
    };
  }];
  boot.initrd.kernelModules = [ "pcie-rockchip-host" "phy-rockchip-pcie" ];
}
```

Which actually touches the exact timeout for which kernel log message I've seen, but it doesn't help, which is quite confusing.
