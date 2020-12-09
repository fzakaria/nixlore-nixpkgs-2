From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtl-sdr only accessible as root
Date: Wed, 09 Dec 2020 16:05:43 +0000
Message-ID: <106461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106461
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
rtl-sdr devices can only be accessed by root user
```
Using device #0 Generic RTL2832U OEM
usb_open error -3
Please fix the device permissions, e.g. by installing the udev rules file rtl-sdr.rules
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install gqrx (or cubicsdr) and rtl-sdr (see additional context)
2. Run gqrx and choose the device

**Additional context**

* My user is in the `plugdev` group:
```
extraGroups = ["plugdev"];
```
* The DVB driver is blacklisted:
```
boot.blacklistedKernelModules = [ "dvb_usb_rtl28xxu" ];
```
* udev rules are enabled
```
services.udev.packages = [ pkgs.rtl-sdr ];
```
* The device is listed as:
```
Bus 001 Device 010: ID 0bda:2838 Realtek Semiconductor Corp. RTL2838 DVB-T
```
**Notify maintainers**

@etu

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257339.83cbad92d73 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106461
