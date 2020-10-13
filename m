From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unlocking ZFS volume in a non-interactive SSH session in `initrd` doesn't work
Date: Tue, 13 Oct 2020 13:54:25 +0000
Message-ID: <100417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100417
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to run `zfs load-key -a` non-interactively by connecting to the SSH daemon started in `initrd`, you currently get an error like this:

```
→ nixops ssh mymachine -t -o RequestTTY=yes -o UserKnownHostsFile=./initrd/.known_hosts -- zfs load-key -a
zfs: error while loading shared libraries: libdl.so.2: cannot open shared object file: No such file or directory
```

It's possible to work around this by either running `zfs load-key -a` from an interactive SSH session or by running `(source /etc/profile; zfs load-key -a)` from `nixops ssh`.

The reason for this is that in the non-interactive session the env-var `LD_LIBRARY_PATH` (which points to `/lib` of the `extra-utils` derivation) is missing and therefore no `.so`-files can be loaded from executables.

**To Reproduce**
Steps to reproduce the behavior:
1. Deploy a config like this to a server with an encrypted ZFS volume that's supposed to be unlocked remotely from `initrd` with SSH:

``` nix
{
  boot = {
    supportedFilesystems = [ "zfs" ];
    kernelPackages = pkgs.linuxPackages_latest;

    initrd = {
      availableKernelModules = [ "xhci_pci" "nvme" "usb_storage" "sd_mod" "virtio-pci" "igb" ];

      network = {
        enable = true;
        ssh = {
          enable = true;
          port = 22;
          authorizedKeys = [];
        };
      };
    };
  };
  fileSystems."/" = {
    device = "tank/safe/root";
    fsType = "zfs";
  };
}
```

2. reboot the machine

3. Try to decrypt the ZFS volume by running sth. like `ssh root@myserver -o UserKnownHostsFile -o RequestTTY=force -t -- '(zfs load-key -a; killall zfs)'`

**Expected behavior**
It should be possible to run commands such as `zfs load-key -a` in a non-interactive script without having to take care of the environment by yourself.

**Notify maintainers**
cc @emily @lopsided98 

**Metadata**

```
[nix-shell:~]# nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 3.0pre20200829_f156513, nixpkgs: /nix/store/4v5gwd9vq1mr11vd07wksljiwhwrlqks-8cgvfn2g8sj2jqnqwjsjnr2ikb8ahvjf-source

[nix-shell:~]# nixos-version
20.09.20201013.f7fe019 (Nightingale)
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.initrd.network.ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100417
