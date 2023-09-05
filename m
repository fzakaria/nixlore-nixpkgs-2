From: "rck" <rck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome keyboard selection misses "English (intl., with AltGr dead keys)"
Date: Tue, 05 Sep 2023 17:16:13 +0000
Message-ID: <253474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253474
X-GitHub-Login: rck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a fresh gnome desktop installation as of today (NixOS 23.05). I did set my usual keyboard layout in `configuration.nix`, which looks all good:

```
 # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_AT.UTF-8";
    LC_IDENTIFICATION = "de_AT.UTF-8";
    LC_MEASUREMENT = "de_AT.UTF-8";
    LC_MONETARY = "de_AT.UTF-8";
    LC_NAME = "de_AT.UTF-8";
    LC_NUMERIC = "de_AT.UTF-8";
    LC_PAPER = "de_AT.UTF-8";
    LC_TELEPHONE = "de_AT.UTF-8";
    LC_TIME = "de_AT.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.exportConfiguration = true;

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  services.gnome.core-utilities.enable = false;

  # Configure keymap in X11
  services.xserver = {
    layout = "us";
    xkbVariant = "altgr-intl";
    xkbModel = "pc105";
  };
```

`localectl status` gives me

```
System Locale: LANG=en_US.UTF-8
               LC_NUMERIC=de_AT.UTF-8
               LC_TIME=de_AT.UTF-8
               LC_MONETARY=de_AT.UTF-8
               LC_PAPER=de_AT.UTF-8
               LC_NAME=de_AT.UTF-8
               LC_ADDRESS=de_AT.UTF-8
               LC_TELEPHONE=de_AT.UTF-8
               LC_MEASUREMENT=de_AT.UTF-8
               LC_IDENTIFICATION=de_AT.UTF-8
  VC Keymap: us
  X11 Layout: us
  X11 Model: pc105
  X11 Variant: altgr-intl
  X11 Options: terminate:ctrl_alt_bksp
```

grepping my nix store for the layout gives me:

```
grep altgr-intl /nix/store/1gp9xys79qzfbrs148fp6rv68846f1g3-xkeyboard-config-2.39/share/X11/xkb/rules/xorg.lst
  altgr-intl      us: English (intl., with AltGr dead keys)
```

The problem is that this layout can not be added in the gnome settings keyboard dialog (see screenshot)

### Expected behavior
"English (intl., with AltGr dead keys)" is available

### Screenshots
The black "Add an Input source" dialog on the right is from NixOs, where this particular option is missing (it has some "intl" variants, but the "AltGr" one is missing). The white one on the left is from a Debian Live VM, the layout I want is the one at the bottom of the list.

![gnomebug](https://github.com/NixOS/nixpkgs/assets/42089/b8cb3870-7aa7-437e-bc54-2af4f73a2073)


### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3103.841889913dfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(roland): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253474
