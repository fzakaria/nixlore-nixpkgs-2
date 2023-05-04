From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish completion generator aarch64 cross-compile
Date: Thu, 04 May 2023 22:07:03 +0000
Message-ID: <230000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230000
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Trying to build an SD card image for a Raspberry Pi 3 B+.

Example flake part:
```
      test = let
        system = "aarch64-linux";
        nixpkgs = nixpkgsUnstable;
        stateVersion = "23.05";
      in
      nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit system;
          inherit nixpkgs;
          inherit stateVersion;
        };

        modules = [
          ({ pkgs, stateVersion, system, modulesPath, ... }: {
            imports = [
              ("${modulesPath}/installer/sd-card/sd-image-aarch64.nix")
              ./users.nix
            ];
            config = {
              environment.systemPackages = with pkgs; [
                curl
                htop
              ];
              nix = {
                extraOptions = "experimental-features = nix-command flakes";
              };
              nixpkgs = {
                buildPlatform.system = "x86_64-linux";
                hostPlatform.system = system;
                config.allowUnfree = true;
              };
              system = {
                stateVersion = stateVersion;
              };
              hardware = {
                enableRedistributableFirmware = true;
              };
              boot.kernelModules = [ "bcm2835-v4l2" ];
              networking = {
                hostName = "test";
                wireless.enable = true;
              };
            };
          })
        ];
```
`nixpkgsUnstable` is `github:nixos/nixpkgs/1a411f23ba299db155a5b45d5e145b85a7aafc42`

### Build log
```
$ nix log /nix/store/x5prjrknzd8zq2vp6yqijda7f703hny2-btrfs-progs-aarch64-unknown-linux-gnu-6.2.2_fish-completions.drv
/nix/store/wvirkzlj5p3bk75rxgayknl29kfz87qm-python3-aarch64-unknown-linux-gnu-3.10.11/bin/python3.10: line 1: ^?ELF^B^A^A^B<B7>^A<80>: not found
/nix/store/wvirkzlj5p3bk75rxgayknl29kfz87qm-python3-aarch64-unknown-linux-gnu-3.10.11/bin/python3.10: line 2: syntax error: unexpected "("
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230000
