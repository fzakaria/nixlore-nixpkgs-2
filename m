From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uvesafb/v86d seems to conflict with a hardening option
Date: Thu, 08 Sep 2022 17:08:53 +0000
Message-ID: <190363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190363
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
v86d via uvesafb refuses to work because some kind of hardening error

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add this module to a MBR based system via imports
```nix
{config, pkgs, lib, ...}: {
  boot.plymouth = {
    enable = true;
    theme = "breeze";
  };
  boot.initrd.kernelModules = [ "uvesafb" ];
  boot.initrd.extraFiles."/usr/v86d".source = config.boot.kernelPackages.v86d;
  boot.kernelParams = [
    "video=uvesafb:mode:${config.boot.loader.grub.gfxmodeBios}-32,mtrr:3,ywrap"
    ''uvesafb.v86d="${config.boot.kernelPackages.v86d}/bin/v86d"''
  ];
}
```
2. Apply the config
3. Reboot
4. See logs from about the time you boot up the machine via `journalctl -r`

### Expected behavior
Screen showing that uvesafb module is loading then plymouth kicking in

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Relevant logs
```
set 08 13:57:52 nixos stage-1-init: [Thu Sep  8 16:57:41 UTC 2022] Starting version 250.4
set 08 13:57:52 nixos stage-1-init: [Thu Sep  8 16:57:41 UTC 2022] running udev...
set 08 13:57:52 nixos kernel: device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
set 08 13:57:52 nixos stage-1-init: [Thu Sep  8 16:57:41 UTC 2022] loading module dm_mod...
set 08 13:57:52 nixos kernel: uvesafb: probe of uvesafb.0 failed with error -22
set 08 13:57:52 nixos kernel: uvesafb: vbe_init() failed with -22
set 08 13:57:52 nixos kernel: uvesafb: Getting VBE info block failed (eax=0x4f00, err=1)
set 08 13:57:52 nixos kernel: clocksource: Switched to clocksource tsc
set 08 13:57:52 nixos kernel: clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x271785701be, max_idle_ns: 440795203568 ns
set 08 13:57:52 nixos kernel: tsc: Refined TSC clocksource calibration: 2711.999 MHz
set 08 13:57:52 nixos kernel: traps: v86d[117] general protection fault ip:40f479 sp:7fffecc8f808 error:0 in v86d[401000+10000]
set 08 13:57:52 nixos kernel: process 'store/44n11ilfmv0nh0znng5a1d358d719c4z-v86d-0.1.10-5.15.59/bin/v86d' started with executable stack
set 08 13:57:52 nixos stage-1-init: [Thu Sep  8 16:57:36 UTC 2022] loading module uvesafb...
set 08 13:57:52 nixos kernel:     BOOT_IMAGE=(hd0,msdos1)/nix/store/15i6pvsw6kr0k2fgxdn5mn1158bk912k-linux-5.15.59/bzImage
set 08 13:57:52 nixos kernel:     TERM=linux
set 08 13:57:52 nixos kernel:     HOME=/
set 08 13:57:52 nixos kernel:   with environment:
set 08 13:57:52 nixos kernel:     splash
set 08 13:57:52 nixos kernel:     /init
set 08 13:57:52 nixos kernel:   with arguments:
```
### Notify maintainers
@codyopel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@nixos ~ 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220811.45c9736`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/etc/flake/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190363
