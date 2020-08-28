From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Fri, 28 Aug 2020 17:27:51 +0000
Message-ID: <96479.c682966323@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-682966323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` said this:
```
72c8ed038946850d345db13f30e259a368d7c3c5 is the first bad commit
commit 72c8ed038946850d345db13f30e259a368d7c3c5
Author: Florian Klink <flokli@flokli.de>
Date:   Mon Aug 19 02:08:46 2019 +0200

    systemd: build with cryptsetup and cryptsetup-generators
    
    There's a circular dependency to systemd via cryptsetup and lvm2
    (systemd -> cryptsetup -> lvm2 -> udev=systemd).
    
    However, cryptsetup only really needs the devmapper component shipped
    with lvm2. So build `pkgs.cryptsetup` with a lvm2 that doesn't come with
    udev.

 nixos/modules/system/boot/systemd.nix      | 2 +-
 pkgs/os-specific/linux/systemd/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix            | 6 +++++-
 3 files changed, 9 insertions(+), 3 deletions(-)
```
```
git bisect log
git bisect start
# bad: [86fa61033a96d3b58838bb399cc16514a0b5c71e] Merge pull request #96008 from baloo/baloo/bugfixes/make-modules-closure_firmware
git bisect bad 86fa61033a96d3b58838bb399cc16514a0b5c71e
# good: [c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38] Merge pull request #95839 from WilliButz/update/grafana-7.1.3
git bisect good c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38
# skip: [9eeff74821ffb6be45cccb0a955c942a012437db] Merge pull request #96182 from oxalica/rust-analyzer
git bisect skip 9eeff74821ffb6be45cccb0a955c942a012437db
# skip: [a93c4f512953395073748d8d79f10f02f4ee45f7] python3Packages.matplotlib: fix deps
git bisect skip a93c4f512953395073748d8d79f10f02f4ee45f7
# good: [609cdfae9aa71ddc74e9f01ef492a19ba5482a05] freeradius: 3.0.20 -> 3.0.21
git bisect good 609cdfae9aa71ddc74e9f01ef492a19ba5482a05
# good: [f20f270e9a363f0882108159d95396dcf59fb5b2] nextdns: 1.7.0 -> 1.7.1
git bisect good f20f270e9a363f0882108159d95396dcf59fb5b2
# bad: [2f5277d92eca0b19096255a67c65bd4864ae54c1] nix-build-uncached: remove the nix wrap (#96357)
git bisect bad 2f5277d92eca0b19096255a67c65bd4864ae54c1
# bad: [24c18f13138360136b2a53b33b01c82e36490572] linux: 5.9-rc1 -> 5.9-rc2
git bisect bad 24c18f13138360136b2a53b33b01c82e36490572
# good: [03964e52b40738bd3066c78f2084ee5f9016c96e] Merge pull request #89546 from andehen/init/snowsql-1.2.5
git bisect good 03964e52b40738bd3066c78f2084ee5f9016c96e
# skip: [91104b5417275b780f6947b46a5c1bcc0d99f10b] Merge branch 'master' into staging-next
git bisect skip 91104b5417275b780f6947b46a5c1bcc0d99f10b
# bad: [566683ab5e76f570f34d0a4ec6484250859fae85] Merge staging into staging-next
git bisect bad 566683ab5e76f570f34d0a4ec6484250859fae85
# skip: [47d561b10fbe36be31c867151627cc0a955e0a63] libinput: 1.15.6 -> 1.16.1
git bisect skip 47d561b10fbe36be31c867151627cc0a955e0a63
# skip: [900b2d5a6c3fc150e7ef983fd7fb99a921585b22] python3: fix impure /bin/sh call in subprocess
git bisect skip 900b2d5a6c3fc150e7ef983fd7fb99a921585b22
# bad: [72c8ed038946850d345db13f30e259a368d7c3c5] systemd: build with cryptsetup and cryptsetup-generators
git bisect bad 72c8ed038946850d345db13f30e259a368d7c3c5
# first bad commit: [72c8ed038946850d345db13f30e259a368d7c3c5] systemd: build with cryptsetup and cryptsetup-generators
```
Combining this with https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-682546223 I'm not really sure `nixos-generate-config` suddenly stops creating the
```nix
boot.initrd.luks.devices."cryptroot".device = "...";
```
line.

I am pretty certain I did check all the installation tests succeed. I'd be very happy if someone could double check my bisect.

Apart from that, let's read some perl, I'd say :-)
