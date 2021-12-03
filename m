From: "rongxuanhong" <rongxuanhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Fri, 03 Dec 2021 07:46:31 +0000
Message-ID: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391
X-GitHub-Login: rongxuanhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In order to get a specific version of gcc, using overlay to override the gcc's src attribute for recompiling it.
When I try to recompile gcc9,eg gcc9.4，before building gcc，it have been stuck at building `bootstrap-stage0-stdenv-linux.drv`, and throw the error message: failed due to signal 11 (Segmentation fault).

### Steps To Reproduce
Steps to reproduce the behavior:
```
# gcc_overlay.nix
self: pkgs:
with pkgs;
{
  gcc9 = lowPrio (wrapCC (gcc9.cc.overrideAttrs ( oldAttrs : rec  {
           version = "9.4.0";
           src = [ ./gcc-9.4.0.tar.xz ];
  })));
}
```
```
# gcc.nix
let
  overlay = import ./gcc_overlay.nix;
  pkgs = import <nixpkgs> { overlays = [ overlay ]; };
in pkgs.gcc9
```
then，just run `nix-build gcc.nix`。

### Expected behavior
recompile any gcc9 version through overlaying the default pkgs.gcc9

### Screenshots
[error output](https://discourse.nixos.org/uploads/default/optimized/2X/a/a0b802d8482d321f9416ac57c42b0b2ab05e06ad_2_690x70.png)

### Additional context
the machine memory is 128G,currently 110G avaliable
nixpkgs version: 2.4pre-rc1
sanbox: yes
system :aarch64

I also tried to build gcc9.4，but overlay the default pkgs.gcc10，it didn‘t show such error，so strange！

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148391
