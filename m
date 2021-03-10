From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 10 Mar 2021 00:09:39 +0000
Message-ID: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Raspberry Pi 3B does not detect `wlan0` interface on unstable channel. 3B+ is unaffected, and old deployment (from 2021-02-03) is unaffected (but I don't know which version of nixpkgs exactly that was built from).

Pinning `firmwareLinuxNonfree` to the previous version `2020-12-18` works around the issue (is there a better way than below?):
```
  nixpkgs.overlays = [(self: super: {
    firmwareLinuxNonfree = super.firmwareLinuxNonfree.overrideAttrs (old: {
      version = "2020-12-18";
      src = pkgs.fetchgit {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
        rev = "b79d2396bc630bfd9b4058459d3e82d7c3428599";
        sha256 = "1rb5b3fzxk5bi6kfqp76q1qszivi0v1kdz1cwj2llp5sd9ns03b5";
      };
      outputHash = "1p7vn2hfwca6w69jhw5zq70w44ji8mdnibm1z959aalax6ndy146";
    });
  })];

```

**To Reproduce**
Steps to reproduce the behavior:
1. deploy current version of nixpkgs (`102eb68ceecbbd32ab1906a53ef5a7269dc9794a`) and reboot
2. `ip addr` only shows `lo` and `eth0`

`dmesg` command also shows this line, which sounds suspicious and does not appear on the working version:
```
brcmfmac: brcmf_sdio_firmware_callback: brcmf_attach failed
```

**Expected behavior**
Expect to see `wlan0` interface.

**Additional context**
I think [this upstream issue](https://github.com/raspberrypi/linux/issues/4145) is related, though I don't see the exact log line mentioned in that issue. This is [fixed upstream](https://lore.kernel.org/linux-firmware/20210216193523.32321-1-matthias.bgg@kernel.org/T/#u), so we just need to wait for that to land (or package a development branch of `linux-firmware`). I haven't tested the current development version of `linux-fimrware` though.

I'm mainly creating this issue so that anybody searching for it finds the workaround.

**Notify maintainers**
@fpletz 

**Metadata**
This looks a bit strange, but I think that's because the machine is deployed from NixOps and doesn't have its own confi.

 - system: `0`
 - host os: `Linux 5.4.94, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre267696.fab6fcdceb2"`
 - channels(kai): `""`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firmwareLinuxNonfree
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115652
