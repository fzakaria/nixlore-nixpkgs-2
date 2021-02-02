From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu-5.2.0 build on unstable possibly broken.
Date: Tue, 02 Feb 2021 13:52:27 +0000
Message-ID: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Adding the line `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` to [vm.nix](https://github.com/Mic92/nixos-shell/blob/93df1dde693635f2573d584c001cc454dd983a1d/examples/vm.nix) and running `NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz make test` I get

>rm: cannot remove '/nix/store/60nv5372byadkkwkwvdimmzn4jm9r3d4-qemu-5.2.0/share/applications/qemu.desktop': No such file or directory
[log file](https://gist.githubusercontent.com/573/0f3e1f4c80183da5f6fd7a034d20a6a5/raw/2d4d80f4abb3fd68aa7ce338b4cbc11417fa4db2/rfhpc57x4qlf5scnnkg4iq6xkjvaby5z-qemu-5.2.0.drv.log)

_Originally posted by @573 in https://github.com/NixOS/nixpkgs/issues/106988#issuecomment-771552800_

**To Reproduce**
Steps to reproduce the behavior:
1. Using https://github.com/Mic92/nixos-shell, when I add the line `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` to [vm.nix](https://github.com/Mic92/nixos-shell/blob/93df1dde693635f2573d584c001cc454dd983a1d/examples/vm.nix)
2. run (using [this](https://github.com/NixOS/nixpkgs/pull/106988/commits/9e403b19a1444b373874b6e9efdd728613c6badc) commit):
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz make test
```

**Expected behavior**
qemu-5.2.0 and vm built and started, as in i. e.
```
NIX_PATH=nixpkgs=https://channels.nixos.org/nixos-20.09/nixexprs.tar.xz make test
```
see screenshots.

**Screenshots**
![grafik](https://user-images.githubusercontent.com/123878/106609044-6ecd9080-6565-11eb-840a-970db2a679a7.png)

**Additional context**

Without the line `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` the build (`NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz`) runs fine.

**Notify maintainers**
cc @Mic92 @blitz @flokli ?

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-19041-Microsoft, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(user): `""`
 - nixpkgs: `/nix/store/w2h7sxjzpg21xxbmr7ghy0042zyxgb2n-9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111651
