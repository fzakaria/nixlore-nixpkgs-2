From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --profile-name crashes with some special characters while creating systemd-boot entry
Date: Sat, 27 Feb 2021 10:35:21 +0000
Message-ID: <114552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114552
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If the profile-name contains characters like `"` or `\` , the generation of the systemd-boot menu will fail. This can only be resolved by removing the destructive entry in `/nix/var/nix/profiles/system-profiles/` - otherwise every future rebuild (no matter the profile) will also fail with the same error.

Long story: When trying to deliberately break/test the output of a PR of me  (#105910, but later I realized that I don't even care about the profile-name for brakage...) I ran into the following issue:
```
$ sudo nixos-rebuild switch -p 'quote"me'
Traceback (most recent call last):
  File "/nix/store/mk9jsjnj6qdngbr458g9rp9f3agp1f30-systemd-boot-builder.py", line 256, in <module>
    main()
  File "/nix/store/mk9jsjnj6qdngbr458g9rp9f3agp1f30-systemd-boot-builder.py", line 225, in main
    write_entry(*gen, machine_id)
  File "/nix/store/mk9jsjnj6qdngbr458g9rp9f3agp1f30-systemd-boot-builder.py", line 108, in write_entry
    with open(tmp_path, 'w') as f:
OSError: [Errno 22] Invalid argument: '/boot/loader/entries/nixos-quote"me-generation-1.conf.tmp'
```
I tried to fix this in the `systemd-boot-builder.py` with `tmp_path = ("%s.tmp" % (entry_file)).encode('unicode_escape')`, using raw strings or using `os.path.realpath(tmp_path)` but they all failed (or maybe I didn't do it properly).
The folders for the generation in `/nix/var/nix/profiles/system-profiles/` were created just fine, but on the vfat-formated `/boot` partition they are not written. Since the same seems to be true from the commandline, I guess it is a problem with the vfat file system, but I got lost a bit while reading about code pages... Interestingly non-ASCII texts like `汉语` work (the entry is shown in the menu, although the profile name is displayed as empty - see #9800)

**Minimum not working example**
A short python script (to be executed as root):
```python
tmp_path = '/boot/loader/entries/nixos-quote"me-generation-1.conf.tmp'

with open(tmp_path, 'w') as f:
    print("It works!")
```
**To Reproduce**
```bash
sudo nixos-rebuild switch -p 'quote"me'
```
or
```bash
sudo nixos-rebuild switch -p 'slash\'
```
**Expected behavior**
It should either fail with a clear message before creating the entry in `/nix/var/nix/profiles/system-profiles/` or `systemd-boot-builder.py` should escape the entries properly. My first thought was that the profile-name should have a limited characterset only (maybe something like `alphanumeric`,`_`,`-` and `+`?), but e.g. the chinese characters at least don't fail catastrophically :thinking:

**Additional context**
```
> df -Th
Filesystem     Type      Size  Used Avail Use% Mounted on
devtmpfs       devtmpfs  3.2G     0  3.2G   0% /dev
tmpfs          tmpfs      32G  1.1G   31G   4% /dev/shm
tmpfs          tmpfs      16G  6.5M   16G   1% /run
tmpfs          tmpfs      32G  432K   32G   1% /run/wrappers
/dev/nvme0n1p1 ext4      1.8T  312G  1.4T  19% /
/dev/nvme0n1p3 vfat      510M  452M   59M  89% /boot
tmpfs          tmpfs     6.3G   85M  6.2G   2% /run/user/1000
```
**Notify maintainers**
@KaiHa added the profile support for the systemd-boot menu

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05.19700101.dirty (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(private): `""`
 - channels(root): `"nixos-21.03pre260787.56bb1b0f7a3, nixos-unstable-21.03pre260232.733e537a8ad, nixos-stable-20.09.2468.c6b23ba64ae, nixos-hardware"`
 - channels(michael): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
module:
    - nixos-rebuild
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114552
