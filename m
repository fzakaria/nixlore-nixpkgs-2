From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incomplete documentation for "build-vm" options (can be used only inside "virtualisation.vmVariant")
Date: Wed, 19 Oct 2022 12:43:05 +0000
Message-ID: <196755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196755
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Documentation for `virtualisation` options such as `virtualisation.resolution` or `virtualisation.sharedDirectories` which are used only for building QEMU VM using `build-vm` command is not containing information that they can be used only inside of `virtualisation.vmVariant`.

For example,

Working configuration:
```
{
  virtualisation.vmVariant = {
    # following configuration is added only when building VM with build-vm
    virtualisation.resolution = { x = 1280; y = 1024; };
  };
}
```Not working configuration:
```
{
  virtualisation.resolution = { x = 1280; y = 1024; };
}
```### Steps To Reproduce
Steps to reproduce the behavior:
1. Create following `flake.nix` file
```
{
  description = "Example";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.05";

  outputs = inputs@{ self, nixpkgs }:

    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {

      nixosConfigurations = {

        my-machine = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [{
            virtualisation.resolution = { x = 1280; y = 1024; };
            documentation.nixos.enable = false;
          }];
        };
      };

      my-machine = self.nixosConfigurations.my-machine.config.system.build.toplevel;
    };
}

```
2. Build VM
```
$ nixos-rebuild build-vm --flake .#my-machine

building the system configuration...
warning: Git tree '/home/imincik/Projects/nix/build-vm-bug' is dirty
error: The option `virtualisation.resolution' does not exist. Definition values:
       - In `/nix/store/c2ashkynf2ihx7mkjwbsjcbd03wl1nd7-source/flake.nix':
           {
             x = 1280;
             y = 1024;
           }
```
### Expected behavior
VM should be successfully built.

Following `flake.nix` works as expected:
```
{
  description = "Example";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.05";

  outputs = inputs@{ self, nixpkgs }:

    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {

      nixosConfigurations = {

        my-machine = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [{
            virtualisation.vmVariant = {
              virtualisation.resolution = { x = 1280; y = 1024; };
            };
            documentation.nixos.enable = false;
          }];
        };
      };

      my-machine = self.nixosConfigurations.my-machine.config.system.build.toplevel;
    };
}

```
```
$ nixos-rebuild build-vm --flake .#my-machine

building the system configuration...
warning: Git tree '/home/imincik/Projects/nix/build-vm-bug' is dirty
trace: warning: system.stateVersion is not set, defaulting to 22.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.

Done.  The virtual machine can be started by running /nix/store/zdyb6rj3gv47sc509za1bdfy0cbn7944-nixos-vm/bin/run-nixos-vm
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3690.47edaa313fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - channels(imincik): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196755
