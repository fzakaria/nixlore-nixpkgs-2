From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Wed, 13 Sep 2023 10:29:04 +0000
Message-ID: <219330.c1717366723@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1717366723
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my [truncated] Pinebook Pro config which has worked fine for months, booting from NVMe:

```
{ pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.loader.generic-extlinux-compatible.enable = true;
  boot.loader.grub.enable = false;

  boot.kernelParams = [
    "console=tty0"
    "cma=32M"
    "console=ttyS0,115200n8"
    "console=ttyAMA0,115200n8"
  ];

  boot.initrd.kernelModules = [
    "nvme"
    "pcie_rockchip_host"
    "phy_rockchip_pcie"

    # Rockchip modules
    "rockchip_rga"
    "rockchip_saradc"
    "rockchip_thermal"
    "rockchipdrm"

    # GPU/Display modules
    "analogix_dp"
    "cec"
    "drm"
    "drm_kms_helper"
    "dw_hdmi"
    "dw_mipi_dsi"
    "gpu_sched"
    "panel_edp"
    "panel_simple"
    "panfrost"
    "pwm_bl"

    # USB / Type-C related modules
    "fusb302"
    "tcpm"
    "typec"

    # Misc. modules
    "cw2015_battery"
    "gpio_charger"
    "rtc_rk808"
  ];
}
```

I recall someone else having difficult with booting NixOS on Pinebook Pro, and that the `boot.kernelParams` console directives were surprisingly required. YMMV.
