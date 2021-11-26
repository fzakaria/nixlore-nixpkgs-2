From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH in initrd is broken because extra-utils.out/bin is linked to /bin/bin/ instead of /bin
Date: Fri, 26 Nov 2021 19:33:59 +0000
Message-ID: <147513.c980347379@nixpkgs.nixlore.dev>
In-Reply-To: <147513@nixpkgs.nixlore.dev>
References: <147513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147513#issuecomment-980347379
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steps to repro? cant repro with this flake

```
nix build && unzstd $(chase ./result/system/initrd) -o initrd-out && mkdir -p initrd && cd initrd && cat ../initrd-out| cpio -id
```

```nix
{
  inputs = {
    #nixpkgs.url = "github:NixOS/nixpkgs/master";
    nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs";
  };

  outputs = inputs@{ self, nixpkgs }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, lib, config, ... }: {
          services.openssh.enable = true;
          boot.initrd.network = {
            enable = true;
            ssh = {
              enable = true;
              authorizedKeys = [ "123" ];
              hostKeys = [
                "${builtins.toString ./key}"
              ];
            };
          };
          boot.initrd = {
                extraFiles."/bin/busybox".source = pkgs.busybox;
                extraFiles."/bin/ip".source = pkgs.iproute2;
          };
        })

        ({ pkgs, lib, config, modulesPath, ... }: {
          documentation.enable = false;
          users.mutableUsers = false;
          users.users.root = {
            password = "root";
          };
          users.users.user = {
            password = "user";
            isNormalUser = true;
            extraGroups = [ "wheel" ];
          };

          imports = [
            #(modulesPath + "/profiles/minimal.nix")
          ];
        })
      ];
    };
    # So that we can just run 'nix run' instead of
    # 'nix build ".#nixosConfigurations.vm.config.system.build.vm" && ./result/bin/run-nixos-vm'
    defaultPackage.x86_64-linux = self.nixosConfigurations.vm.config.system.build.vm;
    defaultApp.x86_64-linux = {
      type = "app";
      program = "${self.defaultPackage.x86_64-linux}/bin/run-nixos-vm";
    };
  };
}
```

```
lsd -l bin --blocks=name
 busybox@ ⇒ /nix/store/jyfqvv15hfkvp1kldjm256w0g9jdqd5h-busybox-1.34.1
 ip@ ⇒ /nix/store/23id2sdxvf8vprwvqv6f51wylr9xc0f5-iproute2-5.14.0


lsd -l nix/store/lp50b09j004jwms084wnh4cy4k970sc3-extra-utils/bin/sshd --blocks=name
 nix/store/lp50b09j004jwms084wnh4cy4k970sc3-extra-utils/bin/sshd*
```
