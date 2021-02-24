From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXD Virtual-Machine (qemu) mode is not working
Date: Wed, 24 Feb 2021 01:01:04 +0000
Message-ID: <114194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114194
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since lxd 4.0 lxd is able to run qemu virtual machines besides just containers
https://discuss.linuxcontainers.org/t/running-virtual-machines-with-lxd-4-0/7519/1

There seem to be hardcoded locations to some /usr/share foloders that are missing, etc

Additionally not sure about qemu inclusion into lxd

A variant of lxd could be built with a flag "useQemu ? false" in the package and a configuration option to toggle it could be added

**To Reproduce**
Steps to reproduce the behavior:
1. `lxc init win10 --empty --vm -c security.secureboot=false -c limits.cpu=4 -c limits.memory=4GB`
2. `lxc start win10`

**Expected behavior**
It tries to boot

**Screenshots**
```
# lxc start win10
Error: lstat /usr/share: no such file or directory
Try `lxc info --show-log win10` for more info
```
**Additional context**
/usr/share hardcoded stuff

**Notify maintainers**

@fpletz @wucke13

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre269343.758b29b5a28, nixpkgs, solaros"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114194
