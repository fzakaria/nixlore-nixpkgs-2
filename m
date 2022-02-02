From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 02 Feb 2022 22:43:40 +0000
Message-ID: <115652.c1028427570@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1028427570
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

I can confirm that on my Pi 3 B, using the default kernel package, from the nixos-21.11-small channel, the wireless interface does not show up (although I do not care too much, since I am not using it).

dmesg output:
```
[   17.109999] brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43430-sdio for chip BCM43430/1
[   17.127291] ieee80211 phy0: brcmf_c_process_clm_blob: clmload (4733 byte file) failed (-52)
[   17.138824] ieee80211 phy0: brcmf_c_preinit_dcmds: download CLM blob file failed, -5
[   17.147000] ieee80211 phy0: brcmf_bus_started: failed: -5
[   17.154101] ieee80211 phy0: brcmf_attach: dongle is not responding: err=-5
[   17.178387] brcmfmac: brcmf_sdio_firmware_callback: brcmf_attach failed
```
I am currently running kernel  5.10.90. Also tried updating to the most recent kernel (5.10.95) running `nixos-rebuild switch --upgrade` but that failed after trying to build the kernel (why is it not available from the cache?) after ~8 h:
```
/nix/store/l8hg0pr20rl5wvcc3dh84vy22wq27rs4-gcc-wrapper-9.3.0/bin/ld: line 256: 412100 Killed                  /nix/store/9l9yai5b2m76y6adl0l9sq3z84rvwmw3-binutils-2.35.2/bin/ld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
make[1]: *** [/build/linux-5.10.95/Makefile:1179: vmlinux] Error 137
make: *** [../Makefile:185: __sub-make] Error 2
builder for '/nix/store/wrw7mak7yjz0wi1qbq7k5ri6bm3pv8jv-linux-5.10.95.drv' failed with exit code 2
cannot build derivation '/nix/store/gb77d0l2f89i791zrd646jpjb3wipvja-nixos-system-raspberrypi-21.11.335700.020d63c7e97.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gb77d0l2f89i791zrd646jpjb3wipvja-nixos-system-raspberrypi-21.11.335700.020d63c7e97.drv' failed
```
Trying to use the rpi3 kernel:
```nix
boot.kernelPackages = pkgs.linuxPackages_rpi3;
```
failed with:
```
building '/nix/store/m2fq6sf7nsq68636pswmwlx459nc380a-linux-5.10.52-1.20210805-modules-shrunk.drv'...
kernel version is 5.10.52
root module: usbhid
  builtin dependency: usbhid
...
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/71907bbzimd2b97gb4wldp0dibs26rrn-linux-5.10.52-1.20210805-modules/lib/modules/5.10.52
builder for '/nix/store/m2fq6sf7nsq68636pswmwlx459nc380a-linux-5.10.52-1.20210805-modules-shrunk.drv' failed with exit code 1
```
```
