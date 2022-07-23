From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Sat, 23 Jul 2022 17:37:57 +0000
Message-ID: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://discourse.gnome.org/t/gnome-43-released/11234
Release notes: https://release.gnome.org/43/

- Schedule: https://wiki.gnome.org/FortyThree
- Project: https://github.com/NixOS/nixpkgs/projects/52
- Hydra: https://hydra.nixos.org/jobset/nixpkgs/gnome
- Previous bump: https://github.com/NixOS/nixpkgs/pull/160343
- Tool for reviewing changelogs: https://github.com/jtojnar/nonemast

## How can you help

- [x] Review unreviewed updates with https://github.com/jtojnar/nonemast
  1. Read the changelog for anything mentioning dependencies or anything else that could affect packaging
  2. Check the diff for changes in `meson.build` files (look especially for changes including `dependency` and for `find_program` functions)
  3. If there are packaging changes required, update the expression and commit changes as a [fixup commit](https://git-scm.com/docs/git-commit#Documentation/git-commit.txt---fixupamendrewordltcommitgt).
  4. Click “Mark as reviewed” button to create an empty review commit
  5. If you can, push your commits to this branch, otherwise Open a pull request against this branch.
- [ ] Create build fixes for packages that [fail to build](https://hydra.nixos.org/jobset/nixpkgs/gnome) (same as steps 3–5 above)
- [ ] Pickup an issue from the [TODO list](https://github.com/NixOS/nixpkgs/projects/52) and fix it
- [ ] Try running the GNOME config in a VM (e.g. with the config below, you can do `nixos-rebuild build-vm -I nixos-config=gnome-config.nix -I nixpkgs=$PWD && ./result/bin/run-*-vm`)

  Example VM config```nix
  { pkgs, config, ... }: {
    environment.systemPackages = with pkgs; [
      gdb
      binutils # readelf
      file
      htop
      less
      ashpd-demo # Testing portals
      # For debug symbols
      glib
      gnome.gnome-session
      gnome.mutter
      gnome.gnome-shell
      packagekit
    ];
    # services.gnome.core-utilities.enable = false;
    # services.gnome.core-developer-tools.enable = true;
    # services.gnome.games.enable = true;
    services.fwupd.enable = true;

    environment.enableDebugInfo = true;
    services.xserver = {
      enable = true;
      # layout = "cz";
      # xkbVariant = "qwerty";

      displayManager.gdm = {
        enable = true;
        debug = true;
      };
      desktopManager.gnome = {
        enable = true;
        debug = true;
      };
    };
    services.openssh.enable = true;

    virtualisation.forwardPorts = [
      # forward local port 2222 -> 22, to ssh into the VM
      { from = "host"; host.port = 2222; guest.port = 22; }
    ];

    console.useXkbConfig = true;
    i18n = {
      defaultLocale = "en_GB.UTF-8";
    };

    programs.gpaste.enable = true;

    users.extraUsers.jtojnar = {
      isNormalUser = true;
      uid = 1000;
      extraGroups = [ "wheel" "networkmanager" ];
      password = "";
      openssh.authorizedKeys.keys = [ "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser" ];
    };

    imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
    virtualisation.memorySize = 3 * 2048;
    virtualisation.diskSize = 28048;
    virtualisation.qemu.options = [ "-device intel-hda" "-device hda-duplex" ];

    environment.etc."modprobe.d/floppy.blacklist.conf".text = ''
      blacklist floppy
    '';
  }
  ```
- [ ] Try switching your system to this branch:
  - Pass `-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/gnome.tar.gz` flag to `nixos-rebuild`
  - With flakes, `nix flake update --override-input nixpkgs github:NixOS/nixpkgs/gnome`
- [ ] Comment with issues you found.

## Main pain points

- Continuation of the GTK 4 migration
- libsoup3 migration
  - Need to decide whether to have
    - one variant of package for each libsoup2 and libsoup3,
    - single package that supports both by switching at runtime based on what is already loaded (e.g. tracker), or
    - single package supporting only libsoup3 when no package depending on libsoup2 (transitively) depends on it
  - https://discourse.gnome.org/t/phodav-transition-notes/10483

Processes can only link against one version of the library (even transitively), or there will be symbol clashes!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182618
base-commit: 2ae7db8ae92f22abf72dc1db47332010762c7154
