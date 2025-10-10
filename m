From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Fri, 10 Oct 2025 05:47:39 +0000
Message-ID: <190314.c3388375708@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-3388375708
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I'm testing with.

The command to run the vm:
```bash
nix run .#nixosConfigurations.testbox.config.system.build.vm
```

flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.05";
  };
  outputs =
    { self, nixpkgs }:
    {
      nixosConfigurations.testbox = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (
            {
              lib,
              modulesPath,
              pkgs,
              ...
            }:
            {
              virtualisation.cores = 4;
              virtualisation.memorySize = 8192;
              imports = [ (modulesPath + "/virtualisation/qemu-vm.nix") ];
              nixpkgs.config.allowUnfreePredicate =
                pkg:
                builtins.elem (lib.getName pkg) [
                  "ciscoPacketTracer8"
                ];
              environment.systemPackages = with pkgs; [
                firefox
                ciscoPacketTracer8
              ];
              users = {
                users.me.password = "me";
                users.me.isNormalUser = true;
                users.me.extraGroups = [ "wheel" ];
              };
              services.displayManager.sddm = {
                enable = true;
                wayland.enable = true;
                settings.General.DisplayServer = "wayland";
              };
              services.desktopManager.plasma6.enable = true;
            }
          )
        ];
      };
    };
}
```
