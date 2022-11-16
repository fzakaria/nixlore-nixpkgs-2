From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu-pro: glxinfo i686 failing with amdgpu-pro or also steam: glXChooseVisual failed again
Date: Wed, 16 Nov 2022 15:00:03 +0000
Message-ID: <201499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201499
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The opengl 32bit stuff in the amdgpu-pro driver segfaults while initializing. I can't describe the error much better, because the back trace of glxinfo has almost no debug symbols.
I'm guessing that this is also the error that currently leads to [steam crashing with the message glXChooseVisual failed](https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1313646134).

### Steps To Reproduce
Steps to reproduce the behavior:
1. have an amd gpu
2. use roughly this config:
```nix
{
  nixpkgs.config = {
    allowUnfree = true;
  };
  programs.steam.enable = true; # optional
  
  services.xserver.videoDrivers = [ "amdgpu-pro" ];
}
```
3. get glxinfo for i686-linux: `nix-build -E 'with import <nixos> { system = "i686-linux"; }; enableDebugging glxinfo'`
4. execute glxinfo and watch it segfault

### Expected behavior
glx(info) working, like glxinfo x86_64 is.

### Screenshots

### Additional context
[gdb debug session with backtrace of glxinfo i686](https://gist.github.com/TilCreator/f4f2bbd51511d3d5777811ae0183b095)

### Notify maintainers
@corngood

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.154, NixOS, 22.11 (Raccoon), 22.11pre426637.013fcdd1068`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-22.05-22.05, nixos-unstable"`
 - channels(tilcreator): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201499
