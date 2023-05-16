From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udev-worker nvidia process failing on unstable
Date: Tue, 16 May 2023 19:05:29 +0000
Message-ID: <232286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232286
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After migrating my dotfiles from [22.11](https://github.com/bddvlpr/nix-dotfiles) to [unstable](https://github.com/bddvlpr/nix-dotfiles/tree/migrate/unstable), my nvidia gpu stopped working after rebooting. I checked journalctl and found out the udev-worker process keeps failing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout the [migration branch](https://github.com/bddvlpr/nix-dotfiles/tree/migrate/unstable) of my dotfiles or use [963006aab35e3e8ebbf6052b6bf4ea712fdd3c28](https://github.com/NixOS/nixpkgs/commit/963006aab35e3e8ebbf6052b6bf4ea712fdd3c28).
2. Add `services.xserver.videoDrivers = [ "nvidia" ];` and enable opengl. (see [nvidia.nix](https://github.com/bddvlpr/nix-dotfiles/blob/fcd875e59e2f637c374965fababa102ffdb7a8cd/hosts/common/nvidia.nix)).
3. Build the system configuration and reboot.

### Logs

```
May 16 18:53:39 dissension (udev-worker)[1307]: nvidia: Process '/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
May 16 18:53:39 dissension (udev-worker)[1307]: nvidia: Process '/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia${i} c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) ${i}; done'' failed with exit code 1.
```

Full log:
```
bddvlpr@dissension ~> journalctl -b | grep nvidia
May 16 18:53:39 dissension kernel: Command line: initrd=\efi\nixos\9cl47y8ikj0yma5an5mkwmr5miqgx8i0-initrd-linux-6.1.28-initrd.efi init=/nix/store/3y8hy5ykyshicldg7715cx2yql51m1is-nixos-system-dissension-23.05.20230516.963006a/init loglevel=4 nvidia-drm.modeset=1
May 16 18:53:39 dissension kernel: Kernel command line: initrd=\efi\nixos\9cl47y8ikj0yma5an5mkwmr5miqgx8i0-initrd-linux-6.1.28-initrd.efi init=/nix/store/3y8hy5ykyshicldg7715cx2yql51m1is-nixos-system-dissension-23.05.20230516.963006a/init loglevel=4 nvidia-drm.modeset=1
May 16 18:53:39 dissension stage-1-init: [Tue May 16 18:53:28 UTC 2023] loading module nvidia...
May 16 18:53:39 dissension kernel: nvidia: loading out-of-tree module taints kernel.
May 16 18:53:39 dissension kernel: nvidia: module license 'NVIDIA' taints kernel.
May 16 18:53:39 dissension kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 248
May 16 18:53:39 dissension kernel: nvidia 0000:01:00.0: vgaarb: changed VGA decodes: olddecodes=io+mem,decodes=none:owns=none
May 16 18:53:39 dissension kernel: nvidia_uvm: module uses symbols nvUvmInterfaceDisableAccessCntr from proprietary module nvidia, inheriting taint.
May 16 18:53:39 dissension kernel: nvidia-uvm: Loaded the UVM driver, major device number 241.
May 16 18:53:39 dissension systemd-modules-load[1250]: Inserted module 'nvidia_uvm'
May 16 18:53:39 dissension (udev-worker)[1307]: nvidia: Process '/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
May 16 18:53:39 dissension (udev-worker)[1307]: nvidia: Process '/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia${i} c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) ${i}; done'' failed with exit code 1.
May 16 18:53:39 dissension kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  530.41.03  Thu Mar 16 19:23:04 UTC 2023
May 16 18:53:39 dissension kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
May 16 18:53:40 dissension kernel: [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 0
```

### Metadata

```console
bddvlpr@dissension ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.28, NixOS, 23.05 (Stoat), 23.05.20230516.963006a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/w18hyx1dwk4pa591rjyv5g6w0ayf3qcz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232286
