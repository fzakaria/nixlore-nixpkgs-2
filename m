From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epkowa recognizes GT-F720 USB scanner only as root
Date: Fri, 12 Jun 2020 13:13:33 +0000
Message-ID: <90184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90184
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to 20.03 my scanner Epson Perfection V30 was not recognized anymore. Since https://github.com/NixOS/nixpkgs/pull/82909 has been applied, it's recognized as root, but not as unprivileged user. My user is in the groups ``scanner`` and ``lp`` as suggested in https://nixos.wiki/wiki/Scanners.

``lsusb`` shows:

```
Bus 001 Device 002: ID 04b8:0131 Seiko Epson Corp. GT-F720 [GT-S620/Perfection V30/V300 Photo]
```


**To Reproduce**
Steps to reproduce the behavior:
```
$ scanimage -L
$
```

**Expected behavior**
``scanimage -L`` should list my scanner as it did on 19.09.

**Additional context**
``sudo SANE_DEBUG_SANEI_USB=3 scanimage -L`` shows
```
[sanei_usb] sanei_usb_find_devices: vendor=0x04b8, product=0x0131
```

but without sudo it doesn't.

``sudo SANE_DEBUG_DLL=3 scanimage -L`` shows this:

```
[dll] add_backend: adding backend `epkowa'
[dll] sane_get_devices
[dll] load: searching backend `epkowa' in `/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane:/nix/store/sdqv2is6wi2ycr8ahpb5ww9zlf9f7k4j-sane-backends-1.0.28/lib/sane'
[dll] load: dlopen()ing `/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane/libsane-epkowa.so.1'
[dll] init: initializing backend `epkowa'
```

whereas without sudo it shows:

```
[dll] add_backend: adding backend `epkowa'
[dll] sane_get_devices
[dll] load: searching backend `epkowa' in `/nix/store/sdqv2is6wi2ycr8ahpb5ww9zlf9f7k4j-sane-backends-1.0.28/lib/sane'
[dll] load: couldn't find backend `epkowa' (No such file or directory)
```

**Notify maintainers**
@symphorien @dominikh

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.45, NixOS, 20.03.2133.8946799e079 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2133.8946799e079"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: epkowa
# a list of nixos modules affected by the problem
module: sane
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90184
