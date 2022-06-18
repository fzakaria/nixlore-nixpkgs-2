From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: remove qt4, fix qt5
Date: Sat, 18 Jun 2022 07:46:54 +0000
Message-ID: <174345.c1159388770@nixpkgs.nixlore.dev>
In-Reply-To: <174345@nixpkgs.nixlore.dev>
References: <174345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174345#issuecomment-1159388770
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some functionality is broken with Qt.

- Anthy works with Firefox: OK.
- Anthy works with GTK3 apps (for example, text fields in `SKK dictionaries` in `uim-pref-gtk3`): OK.
- Anthy works with Qt apps (for example, text fields in `SKK dictionaries` in `uim-pref-qt5`): No.
- `uim-toolbar-gtk3` works: OK.
- `uim-pref-gtk3` works: OK.
- `uim-im-switcher-gtk3` works: OK.
- `uim-toolbar-qt5`:
  - Showing status: OK.
  - Launching `uim-pref-qt5` from the toolbar: Failed with `cannot launch 'uim-pref-qt4'.`
- `uim-pref-qt5`:
  - Works: OK.
  - Note: it shows `uim-pref-qt4` in the title bar.
- `uim-im-switcher-qt5` works: OK.

## How to test basic functions

1. Go to `nixpkgs` directory.

2. `gh pr checkout 174345`

3. Create a file `uim_configuration.nix` with the following contents:
   ```nix
   { config, pkgs, ... }:

   {
     nix.useSandbox = true;
     nix.buildCores = 0;
     nix.optimise.automatic = true;
     nixpkgs.config.allowUnfree = true;

     boot.kernelModules = [ "kvm-amd" "kvm-intel" ];

     environment.systemPackages = with pkgs; [
       firefox
     ];

     nixpkgs.overlays = [(self: super: rec {
     })];

     i18n.inputMethod.enabled = "uim";
     i18n.inputMethod.uim.toolbar = "qtk3";

     services.openssh.enable = true;
     services.openssh.forwardX11 = true;

     services.xserver.enable = true;
     # services.xserver.displayManager.gdm.enable = true;
     # services.xserver.desktopManager.gnome.enable = true;
     services.xserver.displayManager.sddm.enable = true;
     services.xserver.desktopManager.plasma5.enable = true;

     users.users.test = {
       isNormalUser = true;
       uid = 1000;
       description = "Test";
       extraGroups = [ "wheel" ];
       initialPassword = "test";
     };

     system.stateVersion = "20.09";
   }
   ```

4. Run the following command:
   ```bash
   rm -f nixos.qcow2 && nixos-rebuild build-vm -I nixos-config=./uim_configuration.nix -I nixpkgs=. && QEMU_OPTS="-smp 4 -m 4G -enable-kvm -cpu host" ./result/bin/run-nixos-vm
   ```

5. Login with the password `test`.

6. Press `Application Launcher` (lower left button) → `Settings` → `Input Method`.

7. Check `Specify default IM` and choose `Anthy (UTF-8)`.

8. Open Firefox.

9. Focus the address bar.

10. Press Shift-Space.

11. Type `kanji` then press Space.

12. It must shows `漢字`.
