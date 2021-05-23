From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cinnamon: cannot send file to bluetooth device with blueberry
Date: Sun, 23 May 2021 10:49:45 +0000
Message-ID: <124131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124131
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When a device is connected, i.e. a smartphone, with the default bluetooth settings is not possible to send file to the device.
A workaround is to enable `services.blueman`.
Without blueman enabled:

    ❯ cinnamon-settings blueberry
    Using pam module (python3-pampy)
    /nix/store/b9yxzwpfryya2g40b9icsv64qin8xbqb-cinnamon-common-4.6.1/share/cinnamon/cinnamon-settings/cinnamon-settings.py:426: DeprecationWarning: Gtk.Window.set_wmclass is deprecated
    self.window.set_wmclass(wm_class, wm_class)

    Couldn't execute command: Esecuzione del processo figlio «bluetooth-sendto» non riuscita (No such file or directory)

    ~
    ❯ bluetooth-sendto
    The program ‘bluetooth-sendto’ is currently not installed. You can install it by typing:
    nix-env -iA nixos.gnome3.gnome-bluetooth

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS from the KDE iso
2. Switch to Cinnamon, uninstalling all KDE Plasma.
3. Login to Cinnamon
4. Open the Bluetooth Settings and enable it
5. Pair a smartphone
6. Click on the paired device
7. Click the "Send file..." option
8. Nothing happens

**Expected behavior**
After point 7 should appear a dialog window to select a file to send to device.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![bt_2021-05-23](https://user-images.githubusercontent.com/1369198/119257146-488b3980-bbc4-11eb-82ac-3c8539f222b4.png)

**Additional context**
Solved in my own bluetooth module for the `configuration.nix` by inatalling `gnome3.gnome-bluetooth` when cinnamon is enabled:

    environment.systemPackages =
      if config.services.xserver.desktopManager.cinnamon.enable then [
        pkgs.gnome3.gnome-bluetooth
      ] else [ ];

Maybe should be a dependency, at least when installed in a system with bluetooth.

**Notify maintainers**

@mkg20001

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
~
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4025.dc326c78a93 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4025.dc326c78a93"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
/pkgs/desktops/cinnamon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124131
