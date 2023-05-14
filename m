From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: upgrade to wlroots 0_15
Date: Sun, 14 May 2023 06:43:35 +0000
Message-ID: <229711.c1546822044@nixpkgs.nixlore.dev>
In-Reply-To: <229711@nixpkgs.nixlore.dev>
References: <229711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229711#issuecomment-1546822044
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script below works fine，not sure why nixosTests fails


```nix
# nix run -v -L
{
  inputs.nixpkgs.url = "github:wineee/nixpkgs/cage";

  outputs = inputs@{ self, nixpkgs }: let 
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        {
        imports = [ "${nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix" ];
        
        services.cage = {
          enable = true;
          user = "test";
          program = "${pkgs.xterm}/bin/xterm";
        };
        
        users.users.test = {
          isNormalUser = true;
          extraGroups = [ "wheel" ];
          password = "test";
        };
        fonts.fonts = with pkgs; [ dejavu_fonts ];
        virtualisation.qemu.options = [ "-vga none" "-device virtio-vga-gl" "-display gtk,gl=on" ];
        system.stateVersion = "23.05";
      }];
    };
    packages.${system}.default = self.nixosConfigurations.vm.config.system.build.vm;
    apps.${system}.default = {
      type = "app";
      program = "${self.packages.${system}.default}/bin/run-nixos-vm";
    };
  };
}

```
