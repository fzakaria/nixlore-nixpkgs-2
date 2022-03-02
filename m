From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Wed, 02 Mar 2022 10:18:31 +0000
Message-ID: <117046.c1056753339@nixpkgs.nixlore.dev>
In-Reply-To: <117046@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#issuecomment-1056753339
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> needs a rebase and someone to test the pr https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules

Following the link I'm using this flake to test the module:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  # inputs.pkgsReview.url = "github:Artturin/nixpkgs/pipewirejackldpath";
  inputs.pkgsReview.url = "github:stuebinm/nixpkgs/master";
  #inputs.pkgsReview.url = "/home/artturin/nixgits/my-nixpkgs";

  outputs = inputs@{ self, nixpkgs, pkgsReview }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {

          # Disable old module from upstream nixpkgs, if the module is not new
          disabledModules = [ "services/web-apps/mattermost.nix" ];
          imports = [

            # Include the module from the fork/fork you want to test
            "${inputs.pkgsReview}/nixos/modules/services/web-apps/mattermost.nix"

            # For virtualisation settings
            "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
          ];

          # Test-Specific configuration for the module
          services.mattermost = {
            enable = true;
            mutableConfig = false;
          };

          # Documentation for these is in nixos/modules/virtualisation/qemu-vm.nix
          virtualisation = {
            memorySize = 1024 * 3;
            diskSize = 1024 * 3;
            cores = 4;
            msize = 104857600;
          };

          users.mutableUsers = false;
          users.users.root = { password = "root"; };
          users.users.user = {
            password = "user";
            isNormalUser = true;
            extraGroups = [ "wheel" ];
          };
        })
      ];
    };
    # So that we can just run 'nix run' instead of
    # 'nix build ".#nixosConfigurations.vm.config.system.build.vm" && ./result/bin/run-nixos-vm'
    defaultPackage.x86_64-linux =
      self.nixosConfigurations.vm.config.system.build.vm;
    defaultApp.x86_64-linux = {
      type = "app";
      program = "${self.defaultPackage.x86_64-linux}/bin/run-nixos-vm";
    };
  };
}
```
I run into an error when using `nix run`, not sure if I'm doing it wrong or the module has a problem. 
```
✦ ×  nix run
warning: Git tree '/home/pinpox/review-mattermost' is dirty
error: access to canonical path '/nix/store/mp0llrzvhm7phgma5d13mv9l6ipyncsf-mattermost-webapp-6.3.3/config/config.json' is forbidden in restricted mode
(use '--show-trace' to show detailed location information)
```

I'd like to help test it, but need some guidance.
