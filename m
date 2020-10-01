From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Thu, 01 Oct 2020 03:48:46 +0000
Message-ID: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

My normal use could not access the scanner until I added that user to the "disk" group.

The included udev rules installed by [dsseries](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/graphics/sane/backends/dsseries/default.nix) imply they should be under group "scanner".

**To Reproduce**

Steps to reproduce the behavior:
1. in configuration.nix: hardware.sane.dsseries.enable = true
2. plug in a Brother DS-620
3. run `simple-scan` as normal user not in "disk" group; it cannot find scanner
4. run `simple-scan` as root; it can find scanner

**Expected behavior**

The scanner should be usable by a user in the "scanner" group.

**Additional context**

Watching the output of `sudo udevadm monitor -e` while plugging in the scanner, I can see several usb devices (I'm not very familiar with how these things are setup. Seems like the single scanner presents itself as several devices in a tree).
```
$ sudo udevadm monitor -e | grep DEVTYPE | sort | uniq
DEVTYPE=disk
DEVTYPE=scsi_device
DEVTYPE=scsi_host
DEVTYPE=scsi_target
DEVTYPE=usb_device
DEVTYPE=usb_interface
```
I noticed the device file on the last device (with DEVTYPE=disk) looked like this:
```
$ ls -lL /dev/disk/by-id/usb-Brother_DS-620_U63543M8U245853-0\:0 
brw-rw---- 1 root disk 8, 16 Sep 30 22:22 /dev/disk/by-id/usb-Brother_DS-620_U63543M8U245853-0:0
```
Then after adding my user to "disk" group, I was able to access the scanner as non-root.

The udev rules in `/etc/udev/rules.d/50-Brother_DSScanner.rules`:
```
KERNEL=="sg[0-9]*", ATTRS{type}=="0", ATTRS{vendor}=="Brother", ATTRS{model}=="DS-620", MODE="0666", GROUP="scanner", ENV{libsane_matched}="yes"
KERNEL=="sg[0-9]*", ATTRS{type}=="0", ATTRS{vendor}=="Brother", ATTRS{model}=="DS-720D", MODE="0666", GROUP="scanner", ENV{libsane_matched}="yes"
KERNEL=="sg[0-9]*", ATTRS{type}=="0", ATTRS{vendor}=="Brother", ATTRS{model}=="DS-820W", MODE="0666", GROUP="scanner", ENV{libsane_matched}="yes"
KERNEL=="sg[0-9]*", ATTRS{type}=="0", ATTRS{vendor}=="Brother", ATTRS{model}=="DS-920DW", MODE="0666", GROUP="scanner", ENV{libsane_matched}="yes"
```
**Notify maintainers**

@callahad

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244045.1179840f9a8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244045.1179840f9a8"`
 - channels(pat): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.dsseries
# a list of nixos modules affected by the problem
module: <nixpkgs/nixos/modules/services/hardware/sane_extra_backends/dsseries.nix>
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99221
