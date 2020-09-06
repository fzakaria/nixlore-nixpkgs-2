From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Sun, 06 Sep 2020 17:33:01 +0000
Message-ID: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was using `nixos-rebuild build-vm` to test a PR i was working on. At some point i was not able to login and many services don't started.

```
...
running activation script...
malformed JSON string, neither array, object, number, string or atom, at character offset 0 (before "\x{0}\x{0}\x{0}\x{0}...") at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 11.
Activation script snippet 'users' failed (2)
setting up /etc...
removing obsolete symlink ‘/etc/resolv.conf’...
removing obsolete symlink ‘/etc/systemd/resolved.conf’...
chown: invalid user: 'root:root'
Activation script snippet 'var' failed (1)
chown: invalid user: 'root.messagebus'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.root'
chown: invalid user: 'root.nogroup'
Activation script snippet 'wrappers' failed (1)
warning: the group 'nixbld' specified in 'build-users-group' does not exist
starting systemd...
...
```

![Screenshot from 2020-09-06 19-30-31](https://user-images.githubusercontent.com/91113/92331528-9cc2ad80-f077-11ea-9a1e-82c1c1d473b4.png)

![Screenshot from 2020-09-06 19-23-33](https://user-images.githubusercontent.com/91113/92331425-c6c7a000-f076-11ea-888d-84f30561ecf3.png)

```
nix run nixpkgs.libguestfs-with-appliance
mktemp -d
sudo guestmount -a ./nixos.qcow2 -m /dev/sda --ro /tmp/tmp.1F7pugMFFJ
[root@gaming:/tmp/tmp.1F7pugMFFJ]# hexdump -n 2 var/lib/nixos/uid-map
0000000 0000
0000002
```

`/var/lib/nixos/uid-map` and `/etc/shadow` contain only zeros

Related to https://github.com/NixOS/nixpkgs/issues/69365, https://github.com/NixOS/nixpkgs/issues/26788, https://github.com/NixOS/nixpkgs/issues/61755, https://github.com/NixOS/nixpkgs/pull/82755

**To Reproduce**
Steps to reproduce the behavior:

minimal config:
```
{ config, pkgs, ... }:

{
  users.extraUsers.root.password = "root";
  documentation.enable = false;
}
```


1. `nixos-rebuild build-vm -I nixpkgs=~/code/nixpkgs/ -I nixos-config='/home/davidak/root'`
2. start vm: `/nix/store/js7vf96xzsvj6h23p3jcbixlx0qyvmhq-nixos-vm/bin/run-nixos-vm`
3. stop vm when booted
4. build vm again mith different config... and repeat

**Workaround**:

remove disk image file:
`rm ./nixos.qcow2`

now it boots:
```
[davidak@gaming:~/code/nixpkgs]$ /nix/store/js7vf96xzsvj6h23p3jcbixlx0qyvmhq-nixos-vm/bin/run-nixos-vm
Formatting '/home/davidak/code/nixpkgs/nixos.qcow2', fmt=qcow2 cluster_size=65536 compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
```

after removing it, i can't reproduce it anymore.

**Expected behavior**
NixOS boots into working system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97305
