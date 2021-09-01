From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.udev.initrdRules fails to rename USB network interfaces?
Date: Wed, 01 Sep 2021 11:25:36 +0000
Message-ID: <136371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136371
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following the advice of the NixOS 21.05 release notes, I changed my networking interface renaming rules from `services.udev.extraRules` to `services.udev.initrdRules`. However, that did not work. The result is the system hangs for 1m30s with this:
```
A start job is running for /sys/substystem/net/devices/lan0
```
And then continues to boot, without having set the network interface name.

Workaround: use `systemd.network.links.*`, as described in
https://nixos.org/manual/nixos/stable/index.html#sec-custom-ifnames (although
it sounds like it, it doesn't require systemd networkd).

There are NixOS VM tests for renaming network interfaces (and they pass), so
perhaps this has something to do with me using **USB-to-ethernet adapters**?

### Steps To Reproduce
Steps to reproduce the behavior:
1. On NixOS 20.09, configure network interface names with `services.udev.extraRules` (for USB-to-ethernet adapters).
2. Upgrade to NixOS 21.05, change `services.udev.extraRules` to `services.udev.initrdRules` (according to release notes).
3. See NixOS hang 1m30s on boot (`A start job is running for /sys/substystem/net/devices/lan0`), but still fail to name the network interfaces.

### Expected behavior
I expect naming network interfaces with udev rules continue to work, especially as that's documented to work.

### Notify maintainers

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.udev.initrdRules
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136371
