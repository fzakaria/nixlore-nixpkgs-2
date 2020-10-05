From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Mon, 05 Oct 2020 22:58:28 +0000
Message-ID: <99648.c703933134@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-703933134
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very important! I plan to test the images.

Very good that you also document the process.

Does "Desktop Release Blocking Requirements" mean testing the live environment or a new install?

We should extend it with instructions to **how** test these cases. Like "User switching" should provide a config with multiple test users. In the end, it should be a checklist that you can work off without thinking about it.

We should also test **install** und **upgrade**.

(the link is for 20.03)

https://channels.nixos.org/nixos-20.09/latest-nixos-plasma5-x86_64-linux.iso
https://channels.nixos.org/nixos-20.09/latest-nixos-gnome-x86_64-linux.iso (don't exist)

https://releases.nixos.org/nixos/20.09/nixos-20.09beta538.0cfe5377e89

---

# WIP

## Desktop Release Blocking Requirements

Tested using nixos-plasma5-20.09beta538.0cfe5377e89-x86_64-linux.iso
on Lenovo Thinkpad X230

### Shutdown, reboot, login, logout
Shutting down, rebooting, logging in and logging out must work using standard console commands and the mechanisms offered (if any) by all release-blocking desktops.

- [x] `shutdown now`
- [X] `reboot`
- [x] login?
- [x] logout?

### Using GUI

- [x] shutdown
- [x] reboot
- [x] logout
- [x] login

what is command for login and logout?

### Required Applications
It must be possible to run a browser and a terminal applications from all release blocking desktops.

- [x] Terminal
- [x] Browser

### Desktop Background

The desktop background should be different than the last release.

- [X] KDE has a new default

last: https://distrowatch.com/images/screenshots/nixos-20.03-menu.png

### Artwork
Proposed artwork for the new NixOS release should be used as the background on release-blocking desktops and there should be a new logo.

KDE uses it's default background i guess, not NixOS artwork :exclamation:

where should be a new logo? i see the default NixOS logo in the info app, but i think that is good?

the logo seems squashed tho

![signal-2020-10-06-021234](https://user-images.githubusercontent.com/91113/95144747-b4c24580-0779-11eb-8db1-d8987e150aad.jpeg)

### Release-blocking images must boot
It needs to be verified that all ISO's that are using a release blocking desktop boot cleanly in their supported configurations.

They must boot live when written to a USB stick with **any** of our supported methods documented in the NixOS manual.

USB Drive created with dd on linux (NixOS)

- [X] boots on BIOS
- [x] boots on EFI

I don't have an up to date Mac to test.
I don't want to do the obscure install from another linux instructions. How is that officially supported?

### Release-blocking images must not be excessively large

> TODO: define this? We can easily get comparisons of how large an image was in the release prior.

I guess up to 2 GB is OK? Better near to 1 GB for slow downloads.
It should not be much bigger than the previous **without good reason**.

got numbers with `ls -lah`, file browser shows different

nixos-minimal-20.03.3087.b4db68ff563-i686-linux.iso 539M
nixos-minimal-20.09beta538.0cfe5377e89-i686-linux.iso 563M

nixos-minimal-20.03.3087.b4db68ff563-x86_64-linux.iso 552M
nixos-minimal-20.09beta538.0cfe5377e89-x86_64-linux.iso 576M

nixos-plasma5-20.03.3087.b4db68ff563-x86_64-linux.iso 1.2G
nixos-plasma5-20.09beta538.0cfe5377e89-x86_64-linux.iso 1.3G

nixos-20.03.3087.b4db68ff563-x86_64-linux.ova 1.4G
nixos-20.09beta538.0cfe5377e89-x86_64-linux.ova 1.5G

first release
nixos-gnome-20.09beta980.1b40fb34fdb-x86_64-linux.iso 1.4G

- [X] seems OK

does hydra have a graph for that? yes

https://hydra.nixos.org/job/nixos/release-20.09/nixos.iso_minimal.i686-linux#tabs-charts
https://hydra.nixos.org/job/nixos/release-20.09/nixos.iso_minimal.x86_64-linux#tabs-charts
https://hydra.nixos.org/job/nixos/release-20.09/nixos.iso_plasma5.x86_64-linux#tabs-charts
https://hydra.nixos.org/job/nixos/release-20.09/nixos.iso_gnome.x86_64-linux#tabs-charts

it takes very long to load

### Working sound
Installed system should be able to play back sound

- [X] works

open youtube in browser

### Non-crashing desktop
Not any part of the release blocking desktop should crash when interacted with, on startup, or be non-functional.

- [X] haven't noticed any issues, but also not used exessively

### Automatic mounting
Automatic mounting of removable media on insertion must work in release-blocking desktops.

- [X] works

maybe it's actually mounted when opened in file browser, but that makes sense

### Printing
Printing must work in release-blocking desktops on at least one printer available to those performing validation testing.

i don't have a printer

### `nix-env`
Software should be able to be installed, removed, and updated with nix-env.

- [X] install
- [X] update
- [X] remove
```
[nixos@nixos:~]$ nix-env -iA nixos.htop nixos.micro
installing 'htop-3.0.1'
installing 'micro-2.0.5'
these paths will be fetched (3.58 MiB download, 12.68 MiB unpacked):
  /nix/store/86ix01ka3b9z055a0mhhwhkpcziiy9bf-htop-3.0.1
  /nix/store/q2jca1wkyd7dkr9gg6bcdlhwxcli9l3m-micro-2.0.5
  /nix/store/r2wvgnr54vmwnjvzyqdixv8xbn362jgh-mailcap-2.1.48
copying path '/nix/store/r2wvgnr54vmwnjvzyqdixv8xbn362jgh-mailcap-2.1.48' from 'https://cache.nixos.org'...
copying path '/nix/store/86ix01ka3b9z055a0mhhwhkpcziiy9bf-htop-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q2jca1wkyd7dkr9gg6bcdlhwxcli9l3m-micro-2.0.5' from 'https://cache.nixos.org'...
building '/nix/store/7d0hzl82r31ychwj8bzzascrkjsaap28-user-environment.drv'...
created 10 symlinks in user environment

[nixos@nixos:~]$ sudo nix-channel --update
unpacking channels...
created 1 symlinks in user environment

[nixos@nixos:~]$ nix-env -u
upgrading 'htop-3.0.1' to 'htop-3.0.2'
these paths will be fetched (0.08 MiB download, 0.22 MiB unpacked):
  /nix/store/xl6nwhwrb5mrzrb0p1i7c85w2l4f20lj-htop-3.0.2
copying path '/nix/store/xl6nwhwrb5mrzrb0p1i7c85w2l4f20lj-htop-3.0.2' from 'https://cache.nixos.org'...
building '/nix/store/4mvm9y6i3z4gcqm6llcns901k1q2xa8j-user-environment.drv'...
created 10 symlinks in user environment
```
### Keyboard layout configuration

If a particular keyboard layout has been configured for the system, that keyboard layout must be used:
  * When unlocking encrypted storage volumes during boot (but see footnotes)
  * When logging in at a console
  * When logging in via the default login manager for a release-blocking desktop
  * After logging in to a release-blocking desktop, if the user account does not have its own keyboard layout configuration for that desktop (if there is such a user/desktop-specific configuration, it must be used when that user logs in to that desktop)

needs install i guess
please provide instructions

### Desktop Keyring

Saving passwords to and retrieving passwords from the default keyring must work for all release-blocking desktops.

please provide instructions

### User switching
User switching must work using the mechanisms offered (if any) by all release-blocking desktops in their default configuration.

needs instructions
