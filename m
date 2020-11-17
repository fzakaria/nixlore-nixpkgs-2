From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd unit doesn't report IP traffic
Date: Tue, 17 Nov 2020 17:39:45 +0000
Message-ID: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Systemd is supposed to account IP traffic for all units that are being ran. Currently when I run `systemctl status someunit.service` it returns `[…]IP: 0B in, 0B out[…]` regardless of the amount of traffic the unit has already made.

**To Reproduce**
Steps to reproduce the behavior:
1. `systemctl status systemd-timesyncd.service | grep IP:`

**Expected behavior**
I would expect to see any number of bytes being displayed but not zero.

**Additional context**
This is happening on 20.09 as well as on unstable.

**Notify maintainers**
@NixOS/systemd 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.2, NixOS, 21.03pre251971.a371c107116 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251971.a371c107116"`
 - channels(andi): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Also happening on this 20.09 revision: f41c0fc7d8e49d94220f74495d4d702922df2a67

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104070
