From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose SDL2 as sdl2 in pkgconfig to maintian consistency with other distros
Date: Wed, 13 Oct 2021 15:14:47 +0000
Message-ID: <141523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141523
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was attempting to use [this zig wrapper for SDL](https://github.com/MasterQ32/SDL.zig), and compilation failed because ld couldn't find `sdl2`. At first, I thought this was because of #24744, however, after changing the build script to use `SDL2` instead of `sdl2`, it worked. I assume the library used `sdl2` because it is how every other distro exposes the library, and I don't see a reason why Nix needs to change this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use this shell.nix
```nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [ SDL2 pkgconf ];
  }
```
2. Clone and build https://github.com/MasterQ32/SDL.zig

### Expected behavior
The line `exe.linkSystemLibrary("sdl2");` is able to find SDL2.

### Notify maintainers

@cpages

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"nixos-21.11pre293730.1ca6b0a0cc3"`
 - nixpkgs: `/nix/store/51b74bw26ldmlj9yi3h7v3scsjl8fdg8-z7qikyiq6zfhxc7k7721z3zcrlpxy9s6-source`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141523
