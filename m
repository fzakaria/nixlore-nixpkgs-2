From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 01:57:06 +0000
Message-ID: <99648.c706637536@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706637536
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# NixOS 20.09 GNOME Q.A

### Shutdown, reboot, login, logout
Shutting down, rebooting, logging in and logging out must work using standard console commands and the mechanisms offered (if any) by all release-blocking desktops.

- [x] shutdown/poweroff
- [x] reboot
- [x] login
- [x] logout

I also tested suspend, but that can be fickle.

### Required Applications
It must be possible to run a browser and a terminal applications from all release blocking desktops.

- [x] browser

Firefox started.

- [x] terminal

gnome-terminal is tested to start anyways.

### Desktop Background

The desktop background should be different than the last release.

This was more of a todo, so skipping.

### Artwork
Proposed artwork for the new NixOS release should be used as the background on release-blocking desktops and there should be a new logo.

This was also more of a todo, but we do use a NixOS wallpaper
- [x] uses nixos wallpaper

### Release-blocking images must boot
It needs to be verified that all ISO's that are using a release blocking desktop boot cleanly in their supported configurations.

They must boot live when written to a USB stick with **any** of our supported methods documented in the NixOS manual.

USB Drive created with dd on linux (NixOS)

- [X] Boots on EFI
- [x] Boots on BIOS

### Release-blocking images must not be excessively large
Firefox told me the download was 1.3 GiB, that's pretty good.

### Working sound
Installed system should be able to play back sound

I tested this in various ways, since I think it should be able to play back **sound** in several ways

- [x] Played a video in firefox
- [x] system bell and volume sound
- [x] Plugged in a headphones and listened to same video
- [x] Downloaded video with youtube-dl and listening in gnome-music
- [x] The above with headphones

### Non-crashing desktop
Not any part of the release blocking desktop should crash when interacted with, on startup, or be non-functional.

- [x] doesn't crash

### Automatic mounting
Automatic mounting of removable media on insertion must work in release-blocking desktops.

- [x] Mounted a LUKS encrypted USB

### Printing
Printing must work in release-blocking desktops on at least one printer available to those performing validation testing.

- [x] Printed a test page on installed system

### `nix-env`
Software should be able to be installed, removed, and updated with nix-env.

- [x] Install
- [x] Remove
- [x] Update

### Keyboard layout configuration
- [ ] unlocking encrypted storage volumes - didn't test :x:
- [x] console - this is tested automatically
- [x] When logging in via the default login manager for a release-blocking desktop
- [x] After logging in to a release-blocking desktop, if the user account does not have its own keyboard layout configuration for that desktop (if there is such a user/desktop-specific configuration, it must be used when that user logs in to that desktop)

In this case I made a new user, configured it for dvorak, and it was dvorak when I logged in.

### Desktop Keyring

Saving passwords to and retrieving passwords from the default keyring must work for all release-blocking desktops.

- [ ] :red_circle: It asks me to create `Default Keyring` in live environment

I will mention that we actually fixed this a couple cycles ago, so I feel pretty confident in saying that on the **installed** system it will have a working desktop keyring.

### User switching
User switching must work using the mechanisms offered (if any) by all release-blocking desktops in their default configuration. This requires creating another user.

- [x] User switching

GNOME doesn't seem to provide a "Switch User", so logging and and logging out seem to suffice. And I could create a new user for this.

### GNOME specific etc.
GNOME initial setup shows up which is actually very very helpful in a LIVE environment.

* `services.xserver.libinput.tapping` which enables `tap-to-click` is **not** respected. I think we can use a dconf override in the `gnome3.nix` module to make this work for now.
```
org.gnome.desktop.peripherals.touchpad tap-to-click true
```
* We need to override `favorite-apps` to use `firefox`. This will make it a default item in the dock.

* ~Don't ship epiphany anymore~

This browser is not doing good in nixos atm https://github.com/NixOS/nixpkgs/issues/98819
Fixed in https://github.com/NixOS/nixpkgs/commit/13b192749c2312683ad5db285de66f0352b67f98

* firefox was not using Cantarell

It was using DejaVu instead. Why isn't firefox preferring the system font?

* subpixel rendering?

With the default font of Cantarell it is noticable that lcd subpixel rendering is better. With fonts like Inter I don't really see a different between grayscale or subpixel.
