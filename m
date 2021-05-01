From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Sat, 01 May 2021 04:01:45 +0000
Message-ID: <121226.c830512402@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830512402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to start for me without full GNOME enabled:

phosh.nix
Built using `env NIX_PATH=nixpkgs=$HOME/Projects/nixpkgs:nixos-config=../nix-playground/phosh.nix nix-shell -p '(nixos {}).nixos-rebuild' --run 'nixos-rebuild build-vm'`

Ran using `env QEMU_NET_OPTS="hostfwd=tcp::2222-:22,hostfwd=tcp::7777-:80," ./result/bin/run-*-vm`
```
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    gdb
    dfeet
    bustle
    htop
    gnome3.dconf-editor
    calls
  ];

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.gdm.enable = true;
    displayManager.gdm.debug = true;
    # desktopManager.gnome3.enable = true; # fais without this
  };
  environment.sessionVariables.GNOME_SESSION_DEBUG = "1";

  programs.phosh.enable = true;

  services.openssh.enable = true;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };

  environment.enableDebugInfo = true;

  virtualisation.qemu.options = [ "-device intel-hda -device hda-duplex" ];
  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8048;
}
```
![Screenshot from 2021-05-01 06-02-16](https://user-images.githubusercontent.com/705123/116770293-ec108080-aa42-11eb-9184-0a83dbb8e0ba.png)
```
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1133]: pci id for fd 9: 1234:1111, driver (null)
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1133]: MESA-LOADER: failed to open bochs-drm: /run/opengl-driver/lib/dri/bochs-drm_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1133]: failed to load driver: bochs-drm
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1133]: Running compositor on wayland display 'wayland-0'
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: sending user-changed signal for user jtojnar
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: sent user-changed signal for user jtojnar
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: updating user jtojnar
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1156]: No schemas installed
May 01 03:03:48 nixos gdm-launch-environment][801]: accountsservice: ActUserManager: sending user-changed signal for user gdm
May 01 03:03:48 nixos gdm-launch-environment][801]: accountsservice: ActUserManager: sent user-changed signal for user gdm
May 01 03:03:48 nixos gdm-launch-environment][801]: accountsservice: ActUserManager: updating user gdm
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: sending user-changed signal for user jtojnar
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: sent user-changed signal for user jtojnar
May 01 03:03:48 nixos gdm-password][1100]: accountsservice: ActUserManager: updating user jtojnar
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1141]: gnome-session-binary[1141]: DEBUG(+): Enabling debugging
May 01 03:03:48 nixos gnome-session-binary[1141]: DEBUG(+): Enabling debugging
May 01 03:03:48 nixos /nix/store/cy6sspkl83ip4w3n29y2bvjqqxap2zng-gdm-3.38.2.1/libexec/gdm-wayland-session[1141]: gnome-session-binary[1141]: DEBUG(+): hardware acceleration check is disabled
May 01 03:03:48 nixos gnome-session-binary[1141]: DEBUG(+): hardware acceleration check is disabled
```
Since the bochs-drm error is there too with full GNOME, I suspect some schemas are missing somewhere.
