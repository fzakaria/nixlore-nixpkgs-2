From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Mon, 06 Jul 2026 19:31:54 +0000
Message-ID: <249388.c4896848857@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-4896848857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this on my system (MSI Z690-A WIFI DDR4, i7-12700KF, RX 5700 XT, kernel 7.1.3) by enabling `CONFIG_POWER_RESET` via `boot.kernelPatches`:

```nix
boot.kernelPatches = [{
  name = "enable-power-reset";
  patch = null;
  structuredExtraConfig = with pkgs.lib.kernel; {
    POWER_RESET = yes;
  };
}];
```

Also added:

```nix
systemd.settings.Manager.DefaultTimeoutStopSec = "5s";
```

Root cause: NixOS's default kernel config ships without CONFIG_POWER_RESET=y. Other distros (Arch, CachyOS) enable it by default. Without it, the kernel can't properly trigger the final ACPI reset on some motherboards.

Same hardware ran Arch without issue, same kernel version, different kernel config. This is NixOS-specific.

Things I tried that did NOT work:

- reboot=acpi
- reboot=t (triple fault)
- reboot=pci
- reboot=efi
- reboot=bios
- nowatchdog
- amdgpu.dc=0
- amdgpu.gpu_recovery=1
- Zen kernel

None fixed it. The issue was never the GPU or kernel version, it was a missing kernel config option specific to NixOS's kernel build.

My journal log from before the fix showed systemd reaching "System Shutdown" then the watchdog message before hanging:

```
systemd[1]: Reached target System Shutdown.
systemd[1]: Finished System Reboot.
systemd[1]: Reached target System Reboot.
systemd[1]: Shutting down.
kernel: watchdog: watchdog0: watchdog did not stop!
```

After applying the POWER_RESET fix, reboot completes cleanly with no hang.

Hardware comparison if useful:

- Motherboard: MSI PRO Z690-A WIFI DDR4 (MS-7D25)
- BIOS: 7D25v1N (April 2026) - latest available
- GPU: Sapphire Radeon RX 5700 XT (Navi 10)
- Kernel: 7.1.3 (linuxPackages_latest)
- Distro: NixOS unstable
