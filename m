From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build with raspberry pi with flakes
Date: Sun, 23 Jan 2022 20:14:36 +0000
Message-ID: <156356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156356
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't rebuild on raspberry pi 4 using flakes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos image and install with the configuration from the wiki:
https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4
2. Update channel to nixos-unstable
3. Try rebuilding with a flake
4. It gives the following output:
```
sudo nixos-rebuild switch --flake .#     
[sudo] password for user: 
building the system configuration...
/nix/store/1n4s07415748vn60n3i631sk5njm0061-raspberrypi-builder.sh: illegal option -- g
usage: /nix/store/1n4s07415748vn60n3i631sk5njm0061-raspberrypi-builder.sh -c <path-to-default-configuration> [-d <boot-dir>]
warning: error(s) occurred while switching to the new configuration
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156356
