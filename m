From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox guest data loss/corruption after host kernel update
Date: Sun, 26 Jun 2022 16:51:35 +0000
Message-ID: <179210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179210
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Virtualbox corrupts guest filesystems by randomly flipping bits when the guest writes data to the virtual hard disks.

### Steps To Reproduce

1. Enable virtualbox on the host with

   ```nix
   virtualisation.virtualbox.host.enable = true;
   ```
2. Create a new virtual machine for linux 2.6/3.x/4.x with default settings (1GiB RAM, 8GiB harddisk).  "Insert" a linux live medium into the virtual CD drive.  The virtual hard disk should be placed on a filesystem on a physical hard disk (the bug cannot be triggered if the virtual hard disk is placed on a tmpfs, see below).

3. Start the machine and open a root shell after booting.

4. Execute these commands inside the guest's root shell to write random data onto the hard disk, then read it back and compare it:

   ```shell
   head -c $((4*1024**3)) /dev/urandom | tee /dev/sda | sha224sum
   sync
   echo 3 > /proc/sys/vm/drop_caches
   head -c $((4*1024**3)) /dev/sda | sha224sum
   ```
   **Caution: This will overwrite anything on the guest's virtual hard disk**

### Expected behavior

The shown hashes should match, but in 90% of test runs, they won't.

### Additional context

This bug makes virtualbox quite unreliable: It is still possible to install NixOS inside a virtualbox, but during installation, Nix will report a couple of checksum failures, and sometimes the installation is to be tried more then once.  After that, random failures of random programs occur.  If btrfs is used, this will also complain about checksum errors.

After observing this on my production machine with NixOS 22.05, I tried narrowing down the offending commit.  To this end, I adapted the nixpkgs minimal live cd build recipe to build an image with virtualbox installed on it, and built this agains different nixpkgs versions.  So most of my tests have been performed on a test machine booted from a usb flash drive.

* The offending commit seems to be 19d986621529a9cbb8bd9d39a96efea53df99d7d .  I guess that commit brings in some kernel patch, which is incompatible with the way virtualbox handles disk images.
* The bug occurs when the host's filesystem containing the disk image is `ext4` or `btrfs`.  In both cases, I tried with freshly created filesystems.  The bug does not occur if the disk image is on `tmpfs` (or it occurs with very low probablity).  I haven't tried any other filesystems on the host.
* Just to be sure there isn't a general problem with virtualization:  I failed to reproduce the bug with qemu and a qcow2 disk image.  So it seems to be a virtualbox-only problem.
* I observed the bug on three different machines (two desktop machines with NixOS 22.05 and NixOS 21.11, and one laptop with NixOS 21.11).
* I was also able to reproduce the bug with a [ArchBang](https://archbang.org/) linux live cd inside the guest.  So the bug can probably be triggered by any linux in the guest.  I haven't, however, tried with anything else (e.g. Windows).
* I was also able to reproduce the bug with a live iso based on `nixos-22.05` (currently ccf8bdf72624521358be6bb7d9b524c4cbcf7aff), i.e., with virtualbox 6.1.30 (as opposed to virtualbox 6.1.34 from `nixos-unstable`, currently 6141b8932a5cf376fe18fcd368cecd9ad946cb68).
* By default, the virtual disk controller has it's checkmark "Use Host I/O cache" turned off in the vm config dialog.  Turning it on doesn't help ([it did with a similar problem a decade ago](https://www.virtualbox.org/ticket/10031?cversion=0&cnum_hist=14#comment:22)).
* I cannot reproduce the bug with these linux kernel versions (all checked with current `nixos-unstable`)
    * `linux_4_19` (4.19.247)
    * `linux_5_4` (5.4.198)
    * `linux_5_18` (5.18.4)

  So users of these kernel branches are safe ... until the breaking kernel patch also reaches these branches.

For the record: This is the build recipe I'm using for the live iso
```nix
let

  testScript = pkgs: pkgs.writeShellApplication {
    # Script for destructive (!) read/write test
    # on some GiB of a block device.
    # Example usage: # descructive-test 4 /dev/sda
    # to overwrite and test 4 GiB on /dev/sda
    name = "destructive-test";
    text = ''
      head -c $(($1*1024**3)) /dev/urandom | tee "$2" | sha224sum
      sync
      echo 3 > /proc/sys/vm/drop_caches
      head -c $(($1*1024**3)) "$2" | sha224sum
    '';
  };

  iso-module = { pkgs, ... }: {
    imports = [ <nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix> ];
    isoImage.makeEfiBootable = true;
    isoImage.makeUsbBootable = true;
    #boot.kernelPackages = pkgs.linuxKernel.packages.linux_5_15;
    environment.systemPackages = [
      (testScript pkgs)
      pkgs.parted
      pkgs.btrfs-progs
    ];
    # auto-login into IceWM
    services.xserver = {
      enable = true;
      displayManager.autoLogin.enable = true;
      displayManager.autoLogin.user = "test";
      displayManager.lightdm.enable = true;
      windowManager.icewm.enable = true;
    };
    # user test can start vbox or sudo to root
    users.users = {
      test.isNormalUser = true;
      test.extraGroups = [ "wheel" "vboxusers" "video" ];
      test.initialHashedPassword = "";
      root.initialHashedPassword = "";
    };
    security.sudo.wheelNeedsPassword = false;
    virtualisation.virtualbox.host.enable = true;
  };

  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ iso-module ]; };

in

system.config.system.build.isoImage
```
Maybe I can try to bisect inside the kernel sources, but the compile-reboot-test cycle is quite slow on my machine.

Strangely, I cannot find any reports about similar behaviour.  The closest report might be https://github.com/NixOS/nixpkgs/issues/177911#issuecomment-1166182597 .  It would be interesting for me if this bug can be reproduced/verified by someone else.

### Notify maintainers

I'm not sure if this should be considered a kernel bug (the kernel should probably not change the way disk writes are handled), or a virtualbox bug (at the moment I don't know of any other software affected).

* kernel maintainer team: @TredwellGit @ma27 @nequissimus @alyssais
* virtualbox maintainer: @svanderburg

(by the way: I'm surprised there's only one maintainer for virtualbox.  Thanks for your good work, @svanderburg ; I'm a heavy user!)

### Metadata

This is my production system, which also shows that bug.  But I did most of the tests to reproduce the bug and narrow down the cause with live iso images based on current `nixos-unstable` (6141b8932a5cf376fe18fcd368cecd9ad946cb68).
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1191.ccf8bdf7262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179210
