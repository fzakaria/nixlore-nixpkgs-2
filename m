From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Sun, 07 Mar 2021 19:25:25 +0000
Message-ID: <115310.c792337253@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-792337253
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines
- [ ] package version fits guidelines
- [x] package build on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build

More:

- [x] booted *x86-64 mbr/bios* system
- [x] booted *x86-64 gpt/efi* system
- [x] checked package license: still *GPL3+* according to source repo

##### Possible improvements

- [Naming guidelines](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) require package name and version to be `grub-unstable` and `2021-01-11` (date of upstream commit).  I'm not sure if that is a good idea.  However, this grub greets the user as "GNU GRUB  version 2.05", so it should probably not be "2.04" in the effective package name.  Maybe use "2.05pre-2021-01-11" or something similar?

##### Comments

- Tested inside VirtualBox.
- Relevant part of NixOS configuration for tests:

  ```nix
  {
    boot.loader.grub.efiSupport = true;
    boot.loader.grub.device = "nodev";
    boot.loader.grub.enable = true;
    boot.loader.timeout = 4;
    boot.loader.efi.canTouchEfiVariables = false;
    boot.loader.grub.version = 2;
    boot.loader.grub.splashImage = null;
    boot.loader.grub.font = null;
    boot.loader.grub.efiInstallAsRemovable = true;
    boot.loader.grub.extraConfig = ''
      set color_normal=white/black
      set color_highlight=yellow/dark-gray
    '';
  }
  ```

  Likewise on mbr system, with necessary changes.
- Tested after cherry-picking the pull requests's only commit ad51fef929583a43a5a3d791eba98d79c3a74039 on top of current `nixos-unstable`, that is 102eb68ceecbbd32ab1906a53ef5a7269dc9794a.
- `nixos-rebuild boot` yields this warning message when installing the bootloader

  ```text
    updating GRUB 2 menu...
    installing the GRUB 2 EFI boot loader into /boot...
    Installing for x86_64-efi platform.
    /nix/store/jp4shpma6ia2npq8wcicdkvvzif64ryd-grub-2.04-340-g8fcfd1e0f/sbin/grub-install: warning: cannot open directory `/nix/store/jp4shpma6ia2npq8wcicdkvvzif64ryd-grub-2.04-340-g8fcfd1e0f/share/locale': No such file or directory.
    Installation finished. No error reported.
  ```

  or this

  ```text
    updating GRUB 2 menu...
    installing the GRUB 2 boot loader on /dev/disk/by-id/ata-VBOX_HARDDISK_VBd720cde3-a0dcf48f...
    Installing for i386-pc platform.
    /nix/store/zibr85lkdsnxfq1g40zflrclamflq76q-grub-2.04-340-g8fcfd1e0f/sbin/grub-install: warning: cannot open directory `/nix/store/zibr85lkdsnxfq1g40zflrclamflq76q-grub-2.04-340-g8fcfd1e0f/share/locale': No such file or directory.
    Installation finished. No error reported.
  ```

  I haven't seen this message on NixOS 20.09.  However, it boots fine afterwards.
