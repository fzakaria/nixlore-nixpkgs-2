From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `interception-tools` service no longer working
Date: Sat, 12 Jun 2021 15:50:00 +0000
Message-ID: <126681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126681
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've added `services.interception-tools.enable = true` to my configuration. Since the latest nixos-unstable channel commit (https://github.com/NixOS/nixpkgs/commit/432fc2d9a67f92e05438dff5fdc2b39d33f77997), the `caps2esc` module which was previously enabled by default no longer works.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `services.interception-tools.enable = true` to your configuration
2. Use nixpkgs commit https://github.com/NixOS/nixpkgs/commit/432fc2d9a67f92e05438dff5fdc2b39d33f77997 (latest unstable channel)

**Expected behavior**
The module should be enabled, ie. pressing CapsLock should map to escape, except when holding down the CapsLock button and pressing alongside another key, which should map to Ctrl + other key.

**Additional context**
Here's the output of `systemctl status interception-tools.service`:
```
● interception-tools.service - Interception tools
     Loaded: loaded (/nix/store/ww8jjn911x7zx2q6xqw8z3wg6b0y69hb-unit-interception-tools.service/interception-tools.service; enabled; vendor preset: enabled)
     Active: active (running) since Sat 2021-06-12 23:18:00 +08; 19min ago
   Main PID: 824 (udevmon)
         IP: 0B in, 0B out
         IO: 2.8M read, 0B written
      Tasks: 1 (limit: 9226)
     Memory: 3.5M
        CPU: 39ms
     CGroup: /system.slice/interception-tools.service
             └─824 /nix/store/r4dw5nhkaqa3bd5x03aj5zlhwxvw4lpr-interception-tools-0.6.6/bin/udevmon -c /nix/store/1d442lnl74qs3chdw1x51zybrkad0aby-udevmon.yaml

Jun 12 23:18:00 gastropod systemd[1]: Started Interception tools.
Jun 12 23:18:03 gastropod udevmon[938]: sh: intercept: command not found
Jun 12 23:18:03 gastropod udevmon[939]: sh: caps2esc: command not found
Jun 12 23:18:03 gastropod udevmon[940]: sh: uinput: command not found
Jun 12 23:18:03 gastropod udevmon[942]: sh: intercept: command not found
Jun 12 23:18:03 gastropod udevmon[943]: sh: caps2esc: command not found
Jun 12 23:18:03 gastropod udevmon[944]: sh: uinput: command not found
```
**Notify maintainers**

- Maintainer: @vyp
- Last edited by: @myguidingstar in https://github.com/NixOS/nixpkgs/pull/125910

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(bnjmnt4n): `""`
 - channels(root): `"nixos-21.03pre269343.758b29b5a28"`
 - nixpkgs: `/nix/store/v13yb14bkddyc1rxlrna5j3441pyh0r8-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: interception-tools
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126681
