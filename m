From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_malcontent:_0.7.0_=E2=86=92_0.8.0?=
Date: Thu, 23 Jul 2020 19:49:24 +0000
Message-ID: <93712.c663199435@nixpkgs.nixlore.dev>
In-Reply-To: <93712@nixpkgs.nixlore.dev>
References: <93712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93712#issuecomment-663199435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with `nixos-rebuild build-vm -I nixpkgs=$PWD -I nixos-config=../nix-playground/malcontent.nix`

```nix
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    gdb
  ];

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.gdm = {
      enable = true;
      debug = true;
    };

    desktopManager.gnome3 = {
      enable = true;
      debug = true;
    };
  };

  services.openssh.enable = true;
  services.flatpak.enable = true;
  services.malcontent.enable = true;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "a";
    openssh.authorizedKeys.keys = [ "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser" ];
  };
  users.extraUsers.kodomo = {
    isNormalUser = true;
    uid = 1001;
    password = "b";
  };

  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8048;
  virtualisation.qemu.options = [ "-soundhw hda" ];

  nixpkgs = {
    overlays = [
      (final: prev: {
        gnome3 = prev.gnome3.overrideScope'
          (gfinal: gprev: {
            gnome-software = gprev.gnome-software.overrideAttrs (attrs: {
              mesonFlags = (attrs.mesonFlags or []) ++ [
                "-Dmalcontent=true"
              ];
              buildInputs = (attrs.buildInputs or []) ++ [
                prev.malcontent
              ];
            });
          });
      })
    ];
  };
}
```

the malcontent-control app seems to toggle the switches without any errors but I am still able to install flatpak apps to the child used and browse web, even when I disable it. Perhaps we need to add malcontent to Flatpak or Epiphany too. Also gnome-initial-setup.
