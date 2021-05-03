From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch fails update boot priority.
Date: Mon, 03 May 2021 07:44:41 +0000
Message-ID: <121572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121572
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
after a `nixos-rebuild switch` my boot default options are stuck on generation 96.

I have to manually select the latest generation in the boot menu.

bizarrely:

```
$ mount | grep boot
/dev/nvme0n1p1 on /boot type vfat (rw,noatime,nodiratime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro)

$ cat /boot/loader/loader.conf 
timeout 5
default nixos-generation-104.conf
console-mode keep

$ sudo umount /boot
[sudo] password for daniel: 

$ ls -l /boot/
total 0
drwxr-xr-x  2 root root 0 Jan 26 17:52 .
drwxr-xr-x 18 root root 0 Jan 26 19:13 ..
```

**To Reproduce**
*shrug*

**Expected behavior**
`nixos-rebuild switch` sets boot default to latest generation.

**Screenshots**
I'll reboot and take a photo later.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0, NixOS, 21.05pre285574.8e4fe32876c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(daniel): `""`
 - channels(root): `"nixos-21.05pre285574.8e4fe32876c, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121572
