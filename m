From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failure: nixos.tests.boot.biosUsb: keeps booting after USB transfer failure
Date: Fri, 13 May 2022 20:29:42 +0000
Message-ID: <172922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172922
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/176455602/nixlog/3

Running `nix-build '<nixpkgs/nixos/tests/boot.nix>' -A biosUsb` on nixpkgs e680b5 doesn't show the problem on my machine, unfortunately, so it seems some kind of indeterminism
```
machine # <<< NixOS Stage 1 >>>
machine # 
machine # /init: source: line 125: can't open '/nix/store/zb52zilvazsljqr1p20lyvzwv5bdicf2-mounts.sh': No such file or directory
machine # 
machine # An error occurred in stage 1 of the boot process, which must mount the
machine # root filesystem on `/mnt-root' and then start stage 2.  Press one
machine # of the following keys:
machine # 
machine #   r) to reboot immediately
machine #   *) to ignore the error and continue
```
line 125 of `nixpkgs/nixos/modules/system/boot/stage-1-init.sh` is `source @earlyMountScript@`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172922
