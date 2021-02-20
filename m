From: "srl295" <srl295@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: power.ups does not work correctly for netclient
Date: Sat, 20 Feb 2021 00:04:19 +0000
Message-ID: <113735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113735
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to use NixOS in a UPS client (not server).

When `power.ups.mode = netclient`, the `systemd.services.upsd` and `systemd.services.upsdrv` services shouldn't be running. There is a note that says that `mode` is not used currently.

**To Reproduce**
Steps to reproduce the behavior:
```
  power.ups = {
   enable = true;
   mode = "netclient";
  };
```
Error: `upsd.service` and `upsdrv.service` fail.
```
Warning: no UPS definitions in ups.conf
```
**Expected behavior**
only upsmon should be running

**Notify maintainers**

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.90, NixOS, 20.09.3220.a83ee7565fb (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3220.a83ee7565fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
See also

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113735
