From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Sat, 01 Aug 2020 10:59:42 +0000
Message-ID: <93956.c667513660@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-667513660
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got NixOS VMs working properly, damn this is so cool. @rowanG077, would you mind testing this on your machine for me? Stick the following in a file called `cq-editor-vm.nix`:
```
{ pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];
  virtualisation = {
    memorySize = 8096;
    diskSize = 4000;
    cores = 4;
  };

  environment.systemPackages = [ pkgs.cq-editor ];
  system.stateVersion = "20.03";

  services.xserver = {
    enable = true;
    desktopManager.plasma5.enable = true;
    displayManager.lightdm = {
      enable = true;
      autoLogin = {
        enable = true;
        user = "user";
      };
    };
  };

  users.extraUsers.user = {
    isNormalUser = true;
    extraGroups = [ "audio" ];
    createHome = true;
  };
}
```
You might want to change the virtualisation settings to suit your machine. You can also change plasma5 to xfce if you need something lighter.
Build it with the command `nix-build '<nixpkgs/nixos>' -A config.system.build.vm -I nixos-config=/home/full/path/to/cq-editor-vm.nix` (this process only took about 30 seconds :satisfied:). Run `./result/bin/run-nixos-vm` to open the QEMU VM. Then open up a terminal and test `cq-editor`.
