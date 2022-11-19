From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 22:21:01 +0000
Message-ID: <197188.c1320981824@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320981824
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a minimal VM `rm nixos.qcow2; nixos-rebuild build-vm -I nixos-config=nautilus-minimal.nix -I nixpkgs=$PWD && ./result/bin/run-*-vm`:
```nix
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    bustle
    strace
    gdb
    gnome.nautilus
    gnome.metacity
  ];

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    desktopManager.xterm.enable = true;
    displayManager.lightdm.enable = true;
  };

  services.openssh.enable = true;

  programs.dconf.enable = true;
  services.gnome.tracker.enable = true;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  environment.enableDebugInfo = true;
  nixpkgs.config.allowUnfree = true;
  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8192;
  virtualisation.qemu.options = [ "-device intel-hda" "-device hda-duplex" ];
  virtualisation.forwardPorts = [
    # forward local port 2222 -> 22, to ssh into the VM
    { from = "host"; host.port = 2222; guest.port = 22; }
  ];
}
```
And I can see unusable slowness but it behaves differently from what you see:

- There is about 30 seconds between running `nautilus` and the window appearing.
- Even after the window appears, the “Loading…” will remain in status bar indefinitely.
- Refreshing with `F5` is immediate in the empty home of the VM.

Looking at Session Bus with Bustle, I see repeated `org.a11y.Bus.GetAddress` calls. If I install accessibility bus with
```nix
  services.gnome.at-spi2-core.enable = true;
```
the window will appear just after ~4 seconds, though the unending loading persists (though it does not seem to when I do not start the metacity WM :face_with_spiral_eyes:).

Will try to install the other services I can see accessed in Bustle.
