From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lxd: Add VMs support
Date: Fri, 01 Apr 2022 19:20:39 +0000
Message-ID: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR updates the changes made in #105651 by about 12 months.

Original description:
> LXD has support for virtual machines, but this support isn't present in nixpkgs.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [x] NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### More info about testing

I ran the NixOS tests and they passed successfully.

This PR does not currently include automated tests for VMs, but I did perform manual tests. After building, I ran `sudo result/bin/lxd`, then used the `lxc` CLI to successfully launch a Fedora VM. I was additionally able to interact with `lxd-agent` and run bash inside the VM.

  Shell output
```
$ sudo lxc launch images:fedora/35/cloud testvm -s data -n br0 --vm
Creating testvm
Starting testvm

$ sudo lxc exec testvm bash
[root@testvm ~]#

$ sudo lxc info testvm
Name: testvm
Status: RUNNING
Type: virtual-machine
Architecture: x86_64
PID: 2467145
Created: 2022/04/01 11:57 PDT
Last Used: 2022/04/01 11:57 PDT

Resources:
  Processes: 18
  Disk usage:
    root: 11.55MiB
  CPU usage:
    CPU usage (in seconds): 0
  Network usage:
    enp5s0:
      Type: broadcast
      State: UP
      Host interface: tap9048ab67
      MAC address: 00:16:3e:42:a2:25
      MTU: 1500
      Bytes received: 2.27kB
      Bytes sent: 3.12kB
      Packets received: 14
      Packets sent: 25
      IP addresses:
        inet:  192.168.1.219/24 (global)
        inet6: fd73:e7aa:784e::20e/128 (global)
        inet6: fd73:e7aa:784e:0:216:3eff:fe42:a225/64 (global)
        inet6: fe80::216:3eff:fe42:a225/64 (link)
    lo:
      Type: loopback
      State: UP
      MTU: 65536
      Bytes received: 0B
      Bytes sent: 0B
      Packets received: 0
      Packets sent: 0
      IP addresses:
        inet:  127.0.0.1/8 (local)
        inet6: ::1/128 (local)
```
EDIT: I have verified that it works seamlessly on NixOS if you override the package as follows.
```nix
{
  virtualisation = {
    lxd = {
      enable = true;
      package = pkgs.lxd.override { useQemu = true; };
      recommendedSysctlSettings = true;
    };
  };
  boot.kernelModules = [ "vhost_vsock" ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166858
base-commit: ceee02670c41f466c3a76816b256e8483b0cc3dd
