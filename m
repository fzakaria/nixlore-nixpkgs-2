From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to remote cross-build NixOS configuration from computer to Raspberry Pi using nixos-rebuild
Date: Sat, 18 Feb 2023 09:41:33 +0000
Message-ID: <216930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216930
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a Raspberry 3A+ and a (quite beefy) computer, both running NixOS. I am trying to be able to do the following:
- From my computer, build and update the NixOS configuration of my Raspberry Pi (my computer doing most of the heavy work)

### Steps to reproduce

I have the following `flake.nix` (inspired by [this blog post](https://blog.thalheim.io/2022/11/27/cross-compiling-and-deploying-nixos/)):
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }: {
    nixosConfigurations = {
      rpi = nixpkgs.lib.nixosSystem {
        modules = [ ./configuration.nix {
            # This is the architecture we build from (pkgs.system from above)
            nixpkgs.buildPlatform = "x86_64-linux";
            # pkgsCross.<yourtarget>.system
            nixpkgs.hostPlatform = "aarch64-linux";
          }];
      };
    };
  };
}
```
And the rest of the configuration in `configuration.nix`.

I try to run the following command: `nixos-rebuild switch --fast --build-host localhost --target-host $target_host --flake .#rpi` (where `$target_host` is the IP of my Raspberry Pi, which I manage to connect using SSH), but I get the following error:
```
building the system configuration...
error:
       Failed assertions:
       - Only Raspberry Pi >= 3 supports aarch64.
```
In my computer's NixOS configuration, I have already the following to allow cross-compiling: `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`.

So I have the following questions:
- Why is nixos-rebuild not able to cross-build the configuration, even though I enabled system emulation?
- What do I need to modify to be able to remote cross-build the NixOS configuration to my Raspberry Pi?

## Technical details
```
nix shell nixpkgs#nix-info -c sh -c "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05.20230216.ac1f5b7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - channels(nicomem): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216930
