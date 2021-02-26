From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: Unrecognized git object type: tag
Date: Fri, 26 Feb 2021 06:26:19 +0000
Message-ID: <114439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114439
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building linux-firmware currently fails locally with:

```
nitialized empty Git repository in /nix/store/m1rj36cajnh0nmrjlcj0m44ccj01ynxz-linux-firmware-2021020/.git/
remote: Enumerating objects: 383, done.
remote: Counting objects: 100% (383/383), done.
remote: Compressing objects: 100% (374/374), done.
remote: Total 10822 (delta 202), reused 1 (delta 1), pack-reused 10439
Receiving objects: 100% (10822/10822), 367.12 MiB | 6.23 MiB/s, done.
Resolving deltas: 100% (7037/7037), done.
From https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware
 * [new branch]      main       -> origin/main
 * [new branch]      master     -> origin/master
 * [new tag]         20190312   -> 20190312
 * [new tag]         20190416   -> 20190416
 * [new tag]         20190514   -> 20190514
 * [new tag]         20190618   -> 20190618
 * [new tag]         20190717   -> 20190717
 * [new tag]         20190815   -> 20190815
 * [new tag]         20190923   -> 20190923
 * [new tag]         20191022   -> 20191022
 * [new tag]         20191215   -> 20191215
 * [new tag]         20200122   -> 20200122
 * [new tag]         20200316   -> 20200316
 * [new tag]         20200421   -> 20200421
 * [new tag]         20200519   -> 20200519
 * [new tag]         20200619   -> 20200619
 * [new tag]         20200721   -> 20200721
 * [new tag]         20200817   -> 20200817
 * [new tag]         20200918   -> 20200918
 * [new tag]         20201022   -> 20201022
 * [new tag]         20201118   -> 20201118
 * [new tag]         20201218   -> 20201218
 * [new tag]         20210208   -> 20210208
Unrecognized git object type: tag
Unable to checkout 20210208 from https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git.
builder for '/nix/store/d3lj3ip1ypxl3iaww874s6xj80xgbb78-linux-firmware-2021020.drv' failed with exit code 1
```

To reproduce:

```
ISO_DRV=$(nix-instantiate nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux)
FIRMWARE_DRV=$(nix-store -q -R $ISO_DRV | grep linux-firmware)
nix-build $FIRMWARE_DRV --option substitute false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114439
