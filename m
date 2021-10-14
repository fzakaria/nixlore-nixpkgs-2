From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Thu, 14 Oct 2021 04:36:40 +0000
Message-ID: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using `singularity-tools.buildImage` to create a portable singularity image. It was working until recently, but now it stops at:
```
iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1FF8EFF0+1FEEEFF0 CA00



Booting from ROM...
Probing EDD (edd=off to disable)... ok
```
No progress is made form there, even when left overnight.

### Steps To Reproduce

Steps to reproduce the behavior:
Run `nix-build singularity_image.nix -o ~/r-singularity-aus-bio.img -v`

where `singularity_image.nix` is:
```nix
{ pkgs
  ? import (builtins.fetchGit {
  name = "nixos-master";
  url = https://github.com/NixOS/nixpkgs/;
  ref = "refs/heads/master"; #using bleeding edge packages
  # rev = "e1fc1a80a071c90ab65fb6eafae5520579163783"; # good
  rev = "988da51d9c49a1d43fe28a5f92394f5dbc16eede"; #bad
})
    { #the attributes to import
    }
}:

let
  name = "r-singularity-aus-bio";
in
with pkgs; singularity-tools.buildImage { 
  name = name;
  }
```
### Expected behavior
The above steps should produce a singularity `sif` file at `~/r-singularity-aus-bio.img`.

`Probing EDD (edd=off to disable)... ok` should be followed by `cloading kernel modules` within a few seconds.

### Additional context
Using git bisect, I found that the problem was introduced in 988da51d, which is an update for `qemu` from 6.0.0 to 6.1.0. The problem seems to be in all commits to master after that point.

### Notify maintainers

qemu: @eelco @qyliss
singularity-tools: @cfhammill @jbedo
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: singularity-tools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141596
