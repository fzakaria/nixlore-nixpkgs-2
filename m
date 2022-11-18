From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Fri, 18 Nov 2022 22:21:43 +0000
Message-ID: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The environment variable is meant for debugging and GTK should already choose the correct input method module automatically. For example, GTK 4 will use the `ibus` module on X11 and `wayland` module on Wayland.

###### Things done

- [x] Tested by checking that GTK inspector reports correct input method (as listed in the cell)

<table>
<tr><td><td>gnome-text-editor (GTK 4) <td>gedit (GTK 3)</tr>

<tr><td>GNOME Shell (Wayland)
<td>

- [x] wayland
<td>

- [x] wayland
</tr>

<tr><td>Sway (Wayland)
<td>

- [x] wayland
<td>

- [x] wayland
</tr>

<tr><td>MATE (X11)
<td>

- [x] ibus
<td>

- [x] ibus
</tr>

<tr><td>IceWM (X11)
<td>

- [x] ibus
<td>

- [x] ibus
</tr>

</table>

Configuration
Executing with `nixos-rebuild build-vm --specialisation gnome -I nixpkgs=$PWD -I nixos-config=$HOME/Projects/nix-playground/ibus.nix --keep-going && QEMU_NET_OPTS=hostfwd=tcp::2222-:22 result/bin/run-nixos-vm`:
```nix
{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  environment.systemPackages = [
    pkgs.gnome-text-editor
    pkgs.gedit
    pkgs.gnome-console
  ];

  environment.enableDebugInfo = true;

  specialisation = {
    gnome.configuration = {
      services.displayManager.gdm.enable = true;
      services.desktopManager.gnome.enable = true;
    };

    mate.configuration = {
      services.xserver.enable = true;
      services.xserver.displayManager.lightdm.enable = true;
      services.xserver.desktopManager.mate.enable = true;
    };

    sway.configuration = {
      services.displayManager.ly.enable = true;
      programs.sway.enable = true;
    };

    icewm.configuration = {
      services.xserver.enable = true;
      services.xserver.displayManager.lightdm.enable = true;
      services.xserver.windowManager.icewm.enable = true;
    };
  };


  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ mozc ];
  };

  users.users.jtojnar = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    password = "";
    openssh.authorizedKeys.keys = [
    ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
    };
  };

  users.mutableUsers = false;

  services.spice-vdagentd.enable = true;

  virtualisation = {
    qemu.options = [ "-device intel-hda -device hda-duplex" ];
    memorySize = 2048;
    diskSize = 8192;
  };

  system.stateVersion = "24.11";
}
```
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201815
base-commit: d2b182649dd2f135b046ca43398b824a7220731a
