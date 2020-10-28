From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding r8168 to extraModulePackages fails.
Date: Wed, 28 Oct 2020 10:27:25 +0000
Message-ID: <101914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101914
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description of issue**
On rebuilding my system I get these errors:
```
> sudo nixos-rebuild switch --flake '/etc/nixos#amdboi'
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/n13jpfkwz2gmg2jzp0r0jjmr8ahwxrvc-r8168-5.8.16-8.047.04.drv' failed with exit code 2; last 10 log lines:
  mkdir: cannot create directory '.tmp_222': Permission denied
  mkdir: cannot create directory '.tmp_224': Permission denied
  mkdir: cannot create directory '.tmp_226': Permission denied
  ln: failed to create symbolic link 'source': Permission denied
  make[2]: *** [/nix/store/57mqa0m4irymdpyl60a0sbylkrcbvw4h-linux-5.8.16-dev/lib/modules/5.8.16/source/Makefile:552: outputmakefile] Error 1
  make[1]: *** [/nix/store/57mqa0m4irymdpyl60a0sbylkrcbvw4h-linux-5.8.16-dev/lib/modules/5.8.16/source/Makefile:711: include/config/auto.conf.cmd] Error 2
  make[1]: *** [include/config/auto.conf.cmd] Deleting file 'include/generated/autoconf.h'
  make[1]: unlink: include/generated/autoconf.h: Permission denied
  make: *** [/nix/store/57mqa0m4irymdpyl60a0sbylkrcbvw4h-linux-5.8.16-dev/lib/modules/5.8.16/source/Makefile:185: __sub-make] Error 2
  make: Leaving directory '/nix/store/57mqa0m4irymdpyl60a0sbylkrcbvw4h-linux-5.8.16-dev/lib/modules/5.8.16/build'
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/2adqrvfk7n1x30jh0rw5w8klghz87f9s-kernel-modules.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/l525iq3kjpl9qidr2sic407z7yfgw6vb-linux-5.8.16-modules.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/2z1cx034mvs3z0rvb5jj7khcxkjl4rrl-nixos-system-amdboi-20.09.20201024.95d26c9.drv' failed to build
```
**To Reproduce**
Steps to reproduce the behavior:
1. have this in conf:
```
boot.extraModulePackages = [
  config.boot.kernelPackages.r8168
];
```
**Expected behavior**
No errors I guess.

**Notify maintainers**

@timokau

**Additional context**
I've started managing my system config with flakes. Hopefully I'm doing it right.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.20201024.95d26c9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(kazimazi): `""`
 - channels(root): `"nixos-20.09beta1411.95d26c9a9f2, nixos-stable-20.03.3158.7c2a362b58a, nixos-unstable-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: boot.extraModulePackages
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101914
