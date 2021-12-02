From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd.service fails after suspend
Date: Thu, 02 Dec 2021 17:42:21 +0000
Message-ID: <148306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148306
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After waking up from `systemctl suspend` the unit `nscd.service` is in a failed state 

```
Dec 02 18:25:58 ahorn nscd[444566]: 444566 monitored file `/etc/resolv.conf` was written to
Dec 02 18:25:58 ahorn systemd[1]: Stopping Name Service Cache Daemon...
Dec 02 18:25:58 ahorn systemd[1]: nscd.service: Deactivated successfully.
Dec 02 18:25:58 ahorn systemd[1]: Stopped Name Service Cache Daemon.
Dec 02 18:25:58 ahorn systemd[1]: nscd.service: Consumed 16ms CPU time, received 260B IP traffic, sent 150B IP traffic.
Dec 02 18:25:58 ahorn systemd[1]: Starting Name Service Cache Daemon...
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/passwd` (1)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/group` (3)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/hosts` (4)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/resolv.conf` (5)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/services` (6)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/netgroup` (7)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/nsswitch.conf` (8)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/nsswitch.conf` (8)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/nsswitch.conf` (8)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/nsswitch.conf` (8)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring file `/etc/nsswitch.conf` (8)
Dec 02 18:25:58 ahorn nscd[444792]: 444792 monitoring directory `/etc` (2)
Dec 02 18:25:58 ahorn systemd[1]: Started Name Service Cache Daemon.
Dec 02 18:26:00 ahorn nscd[444792]: 444792 monitored file `/etc/resolv.conf` was written to
Dec 02 18:26:00 ahorn systemd[1]: Stopping Name Service Cache Daemon...
Dec 02 18:26:00 ahorn systemd[1]: nscd.service: Deactivated successfully.
Dec 02 18:26:00 ahorn systemd[1]: Stopped Name Service Cache Daemon.
Dec 02 18:26:00 ahorn systemd[1]: nscd.service: Consumed 16ms CPU time, received 734B IP traffic, sent 476B IP traffic.
Dec 02 18:26:00 ahorn systemd[1]: nscd.service: Start request repeated too quickly.
Dec 02 18:26:00 ahorn systemd[1]: nscd.service: Failed with result 'start-limit-hit'.
Dec 02 18:26:00 ahorn systemd[1]: Failed to start Name Service Cache Daemon.
``` 

```
×  systemctl list-units --failed
  UNIT         LOAD   ACTIVE SUB    DESCRIPTION
● nscd.service loaded failed failed Name Service Cache Daemon

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.
1 loaded units listed.
``` 

Restarting the unit manually with `systemctl restart nscd.service` fixes the problem until the next suspend.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `systemctl suspend`
2. `systemctl list-units --failed`


### Expected behavior
Unit not failed after syspend or restart happens automatically 

### Notify maintainers

@flokli @jameysharp 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/15aj5hdp6rcwambcgwyva0x82dra3m3w-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - nscd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148306
