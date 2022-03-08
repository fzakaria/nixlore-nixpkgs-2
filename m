From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia drivers doesn't load with update to linux 5.16.12
Date: Tue, 08 Mar 2022 10:09:51 +0000
Message-ID: <163298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163298
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the nvidia driver
2. Set ``boot.kernelPackages = pkgs.linuxPackages_latest;``
3. Use nixpkgs revision ``b61740b76d45e5af5ebf21a26f917684c90244b3``
4. rebuild the system, and reboot
5. It will not load the graphical session

### Expected behavior
It open the gdm, to ask the password and start the X11 or wayland session.

### Additional context
The service ``systemd-modules-load.service`` timeout.
It normally display
```
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'kvm_amd'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'bridge'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'macvlan'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'tap'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'tun'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'loop'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'ctr'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'nf_nat_ftp'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'msr'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'nvidia_uvm'
mars 08 10:15:03 marius-nixos systemd-modules-load[593]: Inserted module 'nvidia_modeset'
mars 08 10:15:04 marius-nixos systemd-modules-load[593]: Inserted module 'nvidia_drm'
mars 08 10:15:04 marius-nixos systemd[1]: Finished Load Kernel Modules.
mars 08 10:38:05 marius-nixos systemd[1]: systemd-modules-load.service: Deactivated successfully.
mars 08 10:38:05 marius-nixos systemd[1]: Stopped Load Kernel Modules.
```
But now fails with
```
mars 08 10:54:16 marius-nixos systemd-modules-load[590]: Inserted module 'kvm_amd'
mars 08 10:54:16 marius-nixos systemd-modules-load[590]: Inserted module 'bridge'
mars 08 10:54:16 marius-nixos systemd-modules-load[590]: Inserted module 'macvlan'
mars 08 10:54:16 marius-nixos systemd-modules-load[590]: Inserted module 'tap'
mars 08 10:54:16 marius-nixos systemd-modules-load[590]: Inserted module 'tun'
mars 08 10:54:17 marius-nixos systemd-modules-load[590]: Inserted module 'loop'
mars 08 10:54:17 marius-nixos systemd-modules-load[590]: Inserted module 'ctr'
mars 08 10:54:17 marius-nixos systemd-modules-load[590]: Inserted module 'nf_nat_ftp'
mars 08 10:54:17 marius-nixos systemd-modules-load[590]: Inserted module 'msr'
mars 08 10:54:17 marius-nixos systemd[1]: systemd-modules-load.service: Main process exited, code=killed, status=9/KILL
mars 08 10:54:17 marius-nixos systemd[1]: systemd-modules-load.service: Failed with result 'signal'.
mars 08 10:54:17 marius-nixos systemd[1]: Failed to start Load Kernel Modules.
```
And so, I suspected it due to the nvidia driver, that follow the ``msr`` driver in the standard load order.

Bisection showed this started to happen at b61740b76d45e5af5ebf21a26f917684c90244b3 (at PR #162481)
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220221_caf5172`
 - channels(root): `""`
 - channels(marius): `"home-manager, mariusnur, mlpnur, nixos, nixpkgs, nur, ricenur"`
 - nixpkgs: `/home/marius/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163298
