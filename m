From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flakes: add a module list and the script to create it
Date: Thu, 02 Sep 2021 22:40:09 +0000
Message-ID: <136517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136517
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to override modules in flakes but
```nix
disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];                          
imports = [ "${inputs.mynixpkgs}/nixos/modules/services/desktops/pipewire/pipewire.nix" ];
```didn't work
```
error: infinite recursion encountered

       at /nix/store/y38w1iqhwlsa5aphd2kc1r1qii9al3aj-source/lib/modules.nix:305:28:

          304|         builtins.addErrorContext (context name)
          305|           (args.${name} or config._module.args.${name})
             |                            ^
          306|       ) (lib.functionArgs f);
```
Now it does
`nix build .#nixosConfigurations.vm.config.system.build.vm`
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.mynixpkgs.url = "github:Artturin/nixpkgs/moduleflakes";
  #inputs.mynixpkgs.url = "path:../nixgits/my-nixpkgs";

  outputs = { self, nixpkgs, mynixpkgs }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        mynixpkgs.nixosModules.pipewire-pipewire
        ({ pkgs, inputs, ... }: {
          disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];
          
          services.pipewire.enable = true;
          
          users.users.user = {
            password = "user";
            isNormalUser = true;
          };
        })
      ];
    };
  };
}
```
`imports = [ inputs.mynixpkgs.nixosModules.pipewire-pipewire ];` Doesn't work for some reason, same issue as above. EDIT: inputs. Isn't necessary

###### Things done
removed the commented gitit entry which as been commented since 122d5e497e6d from module-list

the generated flake-module-list has the last 2 path sections to prevent collisions

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136517
base-commit: 126362784184c0b341a5297c7cddffb1d2873d9d
