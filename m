From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compiled nixos closure depends on buildPlatform nix
Date: Thu, 22 Sep 2022 21:15:00 +0000
Message-ID: <192484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192484
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cross-compiled (aarch64) nixos closure depends on buildPlatform (x86_64) nix.
This pollutes the closure of cross-compiled system immensely with all the x86 libraries.

### Steps To Reproduce
Steps to reproduce the behavior:

config.nix:
```
{ ... }:

{
  boot.loader.grub.enable = false;
  fileSystems."/".device = "/dev/disk/by-label/NIXOS_ROOT";

  nixpkgs.hostPlatform = "aarch64-linux";
  nixpkgs.buildPlatform = "x86_64-linux";

  boot.isContainer = true; # shouldn't matter, but decreases the build time

  system.stateVersion = "22.11";
}
```
```
$ nix build -f "<nixpkgs/nixos>"  config.system.build.toplevel -I nixos-config=./config.nix -o system-closure
[...]

$
```
```
$ nix build -f "<nixpkgs>"  pkgs.nix -o nix
[...]

$
```
```
$ nix why-depends ./system-closure ./nix
 nix why-depends ./system-closure ./nix
/nix/store/m4fcxr4fdyyw4mg1bsjbb2biaa8zg5d7-nixos-system-nixos-22.11pre-git
└───/nix/store/1wg68s8pz0da24wiik02mmpzsvyyr6ac-system-path
    └───/nix/store/8ci5lsdvsrpq12hx7nc4pd3hy9f4abf0-nix-2.11.0-doc
        └───/nix/store/3h985ga4wbpnpvi0llvbamhva69wl2k2-nix-2.11.0

$
```
### Expected behavior

system closure should only contain aarch64 binaries

### Metadata

nixpkgs commit d6490a0bd9dfb298fcd8382d3363b86870dc7340

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192484
