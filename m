From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gobi_loader fails on compressed firmwares
Date: Sat, 27 Aug 2022 21:29:54 +0000
Message-ID: <188542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188542
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even with `CONFIG_FW_LOADER_COMPRESS=y` some firmwares cannot be loaded when compressed.

### Steps To Reproduce
```nix
{
services.udev.packages = [ pkgs.gobi_loader ];
hardware.firmware = [
  (pkgs.runCommandNoCC "firmware-gobi-Orange" {} ''
    mkdir -p $out/lib/firmware
    # Copy a firmware obtained from a Windows installation
    # See https://www.thinkwiki.org/wiki/Qualcomm_Gobi_2000
    cp -r ${firmware/gobi} $out/lib/firmware/gobi
  '')
];
}
```

```console
$ ls /run/current-system/firmware/gobi/
amss.mbn.xz  apps.mbn.xz  UQCN.mbn.xz

$ sudo /nix/store/7jv86lpdgi1n625q3sdfvnw8qpqx4wnd-gobi_loader-0.7/lib/udev/gobi_loader -2000 /dev/ttyUSB0 /run/current-system/firmware/gobi
Failed to open firmware: : No such file or directory
usage: /nix/store/7jv86lpdgi1n625q3sdfvnw8qpqx4wnd-gobi_loader-0.7/lib/udev/gobi_loader [-2000] serial_device firmware_dir
```

### Expected behavior
`gobi_loader` should work as well as when `/run/current-system/firmware/gobi` is replaced with a directory containing uncompressed firmwares.

### Notify maintainers
- @alyssais as author of https://github.com/NixOS/nixpkgs/pull/172820
- @0x4A6F as author of c97f57ef9623
- @flokli as author of c7bf1e2a01ae

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.11 (Raccoon), 22.11-patch-de4e3b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/gxyn8m9xsbl6w1904ig697x2d7w0hhgz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188542
