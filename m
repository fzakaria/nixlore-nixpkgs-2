From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-notifyd is not started by dbus
Date: Wed, 09 Dec 2020 21:56:36 +0000
Message-ID: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
xfce4-notifyd is not started by dbus in 20.09
This is verifiable by checking `systemctl` or just `nix-shell -p libnotify --run 'notify-send It works!'`

**To Reproduce**
Add xfce.xfce4-notifyd to systemPackages and cause a dbus restart.

This seems to be a regression between 20.03 and 20.09 (I don't have proof of this, but I'm confident this all worked before I upgraded to 20.09).

**Expected behavior**
That xfce4-notifyd gets picked up by dbus as per https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/dbus.nix#L116-L119

**Notify maintainers**
@worldofpeace 


**Metadata**
```
λ ~/ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                              ~
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 20.09.2076.ffb3aab257e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(dminuoso): `"nixos-unstable-21.03pre253635.2247d824fe0, nixpkgs-unstable-21.03pre250093.0da76dab4c2, nixpkgs-20.09beta992.7badbf18c45, nixpkgs-static"`
 - channels(root): `"nixos-hardware, nixos-20.09.2076.ffb3aab257e, home-manager, nixos-unstable-21.03pre250162.34ad166a830, nixpkgs-unstable-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/home/dminuoso/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- "services/system/dbus.nix"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106494
