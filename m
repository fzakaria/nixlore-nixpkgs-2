From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Mesa drivers break with patchelf 0.11
Date: Sat, 20 Jun 2020 05:40:06 +0000
Message-ID: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ glxinfo
zsh: segmentation fault (core dumped)  glxinfo
```

Bisected to d020ee07cda36787d5bc5fe8a0da0dbbed63859a

**To Reproduce**
Steps to reproduce the behavior:
1. `git checkout d020ee0`
2. `sudo ln -snf $(nix-build . -A mesa.drivers) /run/opengl-driver`
3. `glxinfo`

**Expected behavior**
The same test does not segfault with `d020ee0^`

**Additional context**
This is on a machine with an Intel iGPU, in case this ends up being a driver-specific problem rather than core Mesa / breaking all drivers.

**Notify maintainers**
@domenkozar for patchelf
@primeos @vcunat for mesa

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15-hardened, NixOS, 20.09.git.53bbb34d874 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(delroth): `""`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91145
