From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cadvisor loggs error: "zfs": executable file not found in $PATH
Date: Fri, 27 Nov 2020 12:48:35 +0000
Message-ID: <105139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105139
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cadvisor does not find the zfs binary. In journald I see the following line over and over:
`... cadvisor-start[...]: ... encountered error refreshing zfs watcher: exec: "zfs": executable file not found in $PATH: "zfs fs list -Hp -o name,origin,used,available,mountpoint,compression,type,volsize,quota,referenced,written,logicalused,usedbydataset zroot/safe/docker" =>`

**To Reproduce**
Steps to reproduce the behavior:
1. Set up docker service with zfs storage.
2. Set up cadvisor service

**Expected behavior**
The cadvisor (binary or service) should be able to find the zfs binary, in case zfs filesystems are enabled in the configuration.

**Notify maintainers**
- @offlinehacker

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2016.19db3e5ea27"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - cadvisor
# a list of nixos modules affected by the problem
module:
 - cadvisor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105139
