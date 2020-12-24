From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tup: fusermount not setuid when using nix-shell --pure
Date: Thu, 24 Dec 2020 03:10:27 +0000
Message-ID: <107516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107516
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When running tup via nix-shell --pure, tup does not have a setuid-available fusermount and gets an EPERM when running.

**To Reproduce**
Steps to reproduce the behavior:
1. touch Tupfile
2. nix-shell --pure -p fuse -p tup --run "tup init"
3. nix-shell --pure -p fuse -p tup --run "tup"

**Expected behavior**

tup should run and unmount .tup/mnt. 

**Screenshots**

> fusermount: failed to unmount /home/sheenobu/tmp/.tup/mnt: Operation not permitted
tup error: Unable to unmount the fuse file-system on .tup/mnt (return code = 256). You may have to unmount this manually as root: umount -f .tup/mnt

**Additional context**

https://github.com/gittup/tup/issues/397.

I imagine not putting setuid wrappers in PATH is expected behavior for --pure but it conflicts with the expectations of tup. Without --pure, `updater.full_deps` does not work properly since /run/current-sw /run/wrappers/bin changes on every boot. And with --pure, tup never unmounts its temporary fuse mount.

There are possible fixes in nixpkgs, patching tup to ignore PATH and always run /run/wrappers/bin/fusermount, for example, but there are unintended consequences and tradeoffs I'm probably missing.

Thanks.

**Notify maintainers**

@ehmry 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 20.03.3258.86fa45b0ff1 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09.2344.a3a3dda3bac"`
 - channels(sheenobu): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107516
