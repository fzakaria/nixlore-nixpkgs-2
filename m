From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Thu, 26 Jan 2023 11:12:30 +0000
Message-ID: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With the following `fileSystems`, the `/home` mount fails due to "non-empty
directory there" (logs further below):

~~~nix
{
  "/" = {
    autoFormat = false;
    autoResize = false;
    depends = [ ];
    device = "zroot/root/nixos";
    encrypted = {
      blkDev = null;
      enable = false;
      keyFile = null;
      label = null;
    };
    formatOptions = "";
    fsType = "zfs";
    label = null;
    mountPoint = "/";
    neededForBoot = false;
    noCheck = false;
    options = [ "defaults" "zfsutil" ];
  };
  "/boot" = {
    autoFormat = false;
    autoResize = false;
    depends = [ ];
    device =
      "/dev/disk/by-id/ata-Samsung_SSD_850_PRO_256GB_S1SUNSAFB04586A-part1";
    encrypted = {
      blkDev = null;
      enable = false;
      keyFile = null;
      label = null;
    };
    formatOptions = "";
    fsType = "vfat";
    label = null;
    mountPoint = "/boot";
    neededForBoot = false;
    noCheck = false;
    options = [ "defaults" ];
  };
  "/home" = {
    autoFormat = false;
    autoResize = false;
    depends = [ ];
    device = "zroot/root/home";
    encrypted = {
      blkDev = null;
      enable = false;
      keyFile = null;
      label = null;
    };
    formatOptions = "";
    fsType = "zfs";
    label = null;
    mountPoint = "/home";
    neededForBoot = false;
    noCheck = false;
    options = [ "defaults" "zfsutil" ];
  };
}

~~~

The relevant error log parts from `sudo journalctl --boot` is as follows
(cleaned some probably irrelevant logs from the middle):

~~~
Jan 14 09:37:46 nixos-desktop zfs[1008]: cannot mount 'zroot/root/home': mountpoint or dataset is busy
Jan 14 09:37:46 nixos-desktop systemd[1]: Mounted FUSE Control File System.
Jan 14 09:37:46 nixos-desktop systemd[1]: Mounted Kernel Configuration File System.
Jan 14 09:37:46 nixos-desktop systemd[1]: Finished Apply Kernel Variables.
Jan 14 09:37:46 nixos-desktop systemd[1]: Finished Create Static Device Nodes in /dev.
Jan 14 09:37:46 nixos-desktop systemd[1]: Reached target Preparation for Local File Systems.
Jan 14 09:37:46 nixos-desktop systemd[1]: home.mount: Directory /home to mount over is not empty, mounting anyway.
Jan 14 09:37:46 nixos-desktop systemd[1]: Mounting /home...
Jan 14 09:37:46 nixos-desktop systemd[1]: Starting Rule-based Manager for Device Events and Files...
Jan 14 09:37:46 nixos-desktop systemd[1]: Finished Load/Save Random Seed.
Jan 14 09:37:46 nixos-desktop systemd-udevd[1080]: Using default interface naming scheme 'v252'.
Jan 14 09:37:46 nixos-desktop systemd[1]: zfs-mount.service: Main process exited, code=exited, status=1/FAILURE
Jan 14 09:37:46 nixos-desktop systemd[1]: zfs-mount.service: Failed with result 'exit-code'.
Jan 14 09:37:46 nixos-desktop systemd[1]: Failed to start Mount ZFS filesystems.
~~~

Output from `zfs list` is as follows:

~~~
➜ zfs list
NAME               USED  AVAIL     REFER  MOUNTPOINT
zroot             19.9G   211G       24K  /zroot
zroot/root        19.9G   211G       25K  /zroot/root
zroot/root/home   9.23G   211G     9.23G  /zroot/root/home
zroot/root/nixos  10.7G   211G     10.7G  /zroot/root/nixos
~~~

Finally, even though the boot goes to emergency mode due to the failing
mounting, simply continuing **will then successfully mount the `/home` mount
without any further issues in use**. So this is a somewhat minor issue.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use the above `fileSystems` config with correctly partitioned single-drive setup
2. Install `nixos` and reboot
3. Boot fails with the above error log

However, the issue seems to appear somewhat sporadically during reboots.
Currently, it occurs every time I boot the machine. But when I tried to debug
the issue, sometimes the issue occurred and sometimes not even with the same
config.

### Expected behavior

I expected the boot to succeed.

### Notify maintainers

`zfs` package maintainers (hopefully correct):

@jcumming @jonringer @wizeman @globin

### Additional info

I first posted this issue in `nix-community/disko`
(<https://github.com/nix-community/disko/issues/114>) as I used it for
partitioning and mounting the drives. But the relevant `fileSystems`
config should be the one pasted above (printed from the final config
produced by `disko`). For additional info you can check the issue thread
there (e.g. some settings I have tried to use to debug the issue with no
success).

As mentioned in that thread, I suspect there is a race condition with
some `systemd` service that creates the empty user directory.

My host configuration with relevant parts:

-  [default.nix
   i.e. configuration.nix](https://gist.github.com/e471522f8fecb944c3f4dd1eb4602b89)
-   [hardware-configuration.nix](https://gist.github.com/6c3cc756c281c8fd42bb4c4a8aba74c2)
-   [disko
    partitions.nix](https://gist.github.com/bbf3e52ece6d2a56bba81c0405d102ca)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230113.befc839`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.12.0`
- nixpkgs: `/nix/store/ci0324339l5i3x7q68vigpfcf1jicsgs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212762
