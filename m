From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 12 Apr 2022 22:31:49 +0000
Message-ID: <161788.c1097295022@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097295022
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Test Report (WIP)

Testing on [hardware](https://davidak.de/uses/#workstation) with 1000 Mbit/s download speed.

## GNOME ISO (from 2022-04-04)

### Tested

- [X] Boot Installer (BIOS)
- [X] Boot Installer (EFI)
- [X] Use Installer with AMD GPU
- [x] Use Installer with NVIDIA GPU
- [x] Use Installer with Intel integrated GPU
- [X] Networking (LAN)
- [x] Networking (WLAN)
- [X] "NixOS support" button opens browser
- [X] Use Installer in different language (tested german)
- [X] Boot installed system (BIOS)
- [ ] Boot installed system (EFI)
- [x] Login a root

#### GNOME Desktop

Install took 11:06 minutes and uses 7.6 GB disk space. After boot, the system uses 580 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### KDE Plasma Desktop

Install took 8:17 minutes and uses 7.3 GB disk space. After boot, the system uses 725 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### Xfce Desktop

Install took 6:55 minutes and uses 5.9 GB disk space. After boot, the system uses 507 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### Pantheon Desktop

Install took 7:50 minutes and uses 6.8 GB disk space. After boot, the system uses 749 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [x] Uses NixOS desktop background

#### Cinnamon Desktop

Install took 8:25 minutes and uses 7.8 GB disk space. After boot, the system uses 802 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [x] Uses NixOS desktop background

#### MATE Desktop

Install took 7:27 minutes and uses 6.9 GB disk space. After boot, the system uses 545 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### Enlightenment Desktop

Install took 13:40 minutes and uses 6.4 GB disk space. After boot, the system uses 443 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [ ] Open NixOS manual from menu (available, but does not work)
- [ ] Uses NixOS desktop background

#### LXQt Desktop

Install took 6:45 minutes and uses 6.0 GB disk space. After boot, the system uses 495 MB RAM.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### Lumina Desktop

Install took 6:25 minutes and uses 5.7 GB disk space. After boot, the system uses 447 MB RAM.

Desktop outdated.

- [x] Use a browser
- [x] Use a file manager
- [x] Use Terminal
- [x] Open NixOS manual from menu
- [ ] Uses NixOS desktop background

#### No desktop

Install took 4:56 minutes and uses 4.4 GB disk space. After boot, the system uses 230 MB RAM.

One time it took 12:47 minutes.

- [x] Use Terminal
- [x] Open NixOS manual (`nixos-help`)

## Plasma5 ISO (from 2022-04-13)

### Tested

- [ ] Boot Installer (BIOS)
- [ ] Boot Installer (EFI)
- [ ] Use Installer with AMD GPU
- [ ] Use Installer with NVIDIA GPU
- [ ] Use Installer with Intel integrated GPU
- [ ] Networking (LAN)
- [ ] Networking (WLAN)
- [ ] "NixOS support" button opens browser
- [ ] Use Installer in different language (tested german)

#### Issues

- [ ] GNOME desktop started zoomed out again
- [ ] GNOME desktop screenshot should show desktop with windows like the other screenshots. Establish a standard, document it and stick to it
- [ ] "No desktop" has no screenshot. Show how a system without desktop actually look like (Terminal based, e.g. login with uname)
- [ ] "Xfce" and "XFCE" used in selection screen. use official form (Xfce) always
- [ ] My system had a GPT partitioning scheme, FAT32 boot partition, bcachefs nixos root, swap. I bootet Installer in BIOS mode, choose "Install alongside", shrink swap to use free space for NixOS install. The installer was not able to install GRUB. Install failed (http://termbin.com/366q)
- [ ] Does it even make sense to offer install of GRUB on a GPT disk (with EFI bootloader) and the other way?
- [ ] MBR Disk with NixOS Install. Booted Installer with EFI and installed "alongside". Failed because "/boot/efi doesn't look like an EFI partition" (http://termbin.com/b6n6x)

![IMG_20220413_003753](https://user-images.githubusercontent.com/91113/163096234-3da96d78-a53c-44b6-a497-e9e6004f2c19.jpg)

- [ ] MBR Disk. Booted Installer with EFI and "Erase disk" option. Failed because it was not able to create FAT32 partition. (http://termbin.com/5hg8w) The partition is actually there afterwards, maybe that's the issue you fixed after the image was created?
- [ ] Restarting installer program does not remember settings (possibly upstream feature)
- [ ] When restarting the Installer program, "Erase disk" partitioning option is not available
- [ ] When selecting "Erase disk" the swap option should default to "with Hibernation" for best desktop user experience (upstream feature)
- [ ] The log does not show the actual install steps (upstream issue: https://github.com/calamares/calamares/issues/1921)
- [ ] NixOS specific parts of the installer are not translated (maybe we want to translate them to match Calamares, or offer just english?)
- [ ] With "No desktop" i don't have the selected keyboard layout (german)
