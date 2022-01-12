From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adguardhome service fails
Date: Wed, 12 Jan 2022 16:06:10 +0000
Message-ID: <154775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154775
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I added:
```
services.adguardhome = {
  enable = true;
};
```
to my config and rebuilt. After a few minutes of downloading, it printed this error, and quit:

```
2022/01/12 14:23:54.220384 [info] AdGuard Home, version v0.107.0
2022/01/12 14:23:54.228677 [info] home.upgradeSchema0to1(): called
2022/01/12 14:23:54.228912 [info] deleting /nix/store/36xs8gfxdkfrwl44y4vj2krmscy1a8lf-adguardhome-0.107.0/bin/dnsfilter.txt as we don't need it anymore
2022/01/12 14:23:54.229405 [info] home.upgradeSchema1to2(): called
2022/01/12 14:23:54.229518 [info] deleting /nix/store/36xs8gfxdkfrwl44y4vj2krmscy1a8lf-adguardhome-0.107.0/bin/Corefile as we don't need it anymore
2022/01/12 14:23:54.230035 [info] home.upgradeSchema2to3(): called
2022/01/12 14:23:54.230683 [fatal] dns configuration is not a map
```

I'm running latest nixos-unstable, and the machine is a x86_64-linux, although the same is also happening in `qemu-aarch`.

### Steps to reproduce

Use latest nixos-unstable (currently `b2737d4980a17cc2b7d600d7d0b32fd7333aca88`)

Add the before mentioned code to your config

Rebuild your system

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `""`
 - channels(nix): `""`
 - nixpkgs: `/nix/store/0gaazn04dikcwqrwrw9y0h4x8rmrn3js-1hdyp90ilq8gksc56dryg991kq3pc9bb-source`
```

Maintainers: @numkem and @iagocq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154775
