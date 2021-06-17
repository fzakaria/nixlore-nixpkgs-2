From: "ljleb" <ljleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing any gcc version also installs version 10 and defaults to the latter
Date: Thu, 17 Jun 2021 18:23:18 +0000
Message-ID: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249
X-GitHub-Login: ljleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to launch a shell using the gcc11 package, but `gcc -v` yields "10.3.0" instead of "11.1.0"

**To Reproduce**
Steps to reproduce the behavior:
1. launch a shell with gcc `nix-shell -p gcc11`
2. check gcc version `gcc -v` and recognise something's off

**Expected behavior**
I would expect the version of gcc to be 11.1.0

**Actual behavior**
The version of gcc being selected is 10.3.0.

**Screenshots**
![1623953494](https://user-images.githubusercontent.com/32277961/122451334-03b1b300-cf76-11eb-8c7f-05d3d69fc68d.png)

**Additional context**
Both gcc 11.1.0 and 10.3.0 get installed, and both are in `$PATH`, but 10.3.0 is the first listed in there:
```sh
[nix-shell:~]$ printf '%s\n' ${PATH//:/$'\n'}
/nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23/bin
/nix/store/nn70k5w99m6y59ldxlnb1x6j4q8bbjbq-patchelf-0.12/bin
/nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin
/nix/store/h3f8rn6wwanph9m3rc1gl0lldbr57w3l-gcc-10.3.0/bin # this should not get installed in the first place
/nix/store/d32ym7m2p7lfb6gsghq1dhi61f694k0f-glibc-2.32-46-bin/bin
/nix/store/0vkw1m51q34dr64z5i87dy99an4hfmyg-coreutils-8.32/bin
/nix/store/pd21dgf1vdpxbfx7ilbwb8hs9l3wd6xd-binutils-wrapper-2.35.1/bin
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin
/nix/store/21kw9s3jf419f0fqk53rlnjzlf3h2m2p-gcc-wrapper-11.1.0/bin
/nix/store/wgrmw9d9qmnqdcbxsl98bkhacz8hnw0i-gcc-11.1.0/bin # only this should
...
```

Manually removing `gcc-10.3.0/bin` from `$PATH` is my current workaround, which isn't really user-friendly.

**Notify maintainers**
@alyssais

**Metadata**
```sh
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-142-generic, Ubuntu, 16.04.7 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(abstrack): `"nixpkgs-21.11pre295670.189a1368878"`
 - nixpkgs: `/home/abstrack/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: gcc11
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127249
