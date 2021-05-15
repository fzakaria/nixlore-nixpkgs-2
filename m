From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.18 -> 6.1.22
Date: Sat, 15 May 2021 21:52:52 +0000
Message-ID: <123156.c841730622@nixpkgs.nixlore.dev>
In-Reply-To: <123156@nixpkgs.nixlore.dev>
References: <123156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123156#issuecomment-841730622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123156` at 533265b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.virtualbox
- linuxPackages-libre.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox
- linuxPackages_latest-libre.virtualboxGuestAdditions

  3 packages skipped due to time constraints:

- linuxPackages_testing_bcachefs.virtualbox
- virtualboxHeadless
- virtualboxWithExtpack

  30 packages built successfully:

- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_10.virtualboxGuestAdditions)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14.virtualboxGuestAdditions
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19.virtualboxGuestAdditions
- linuxPackages_4_4.virtualbox
- linuxPackages_4_4.virtualboxGuestAdditions
- linuxPackages_4_9.virtualbox
- linuxPackages_4_9.virtualboxGuestAdditions
- linuxPackages_5_11.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_11.virtualboxGuestAdditions (linuxPackages_latest.virtualboxGuestAdditions)
- linuxPackages_5_12.virtualbox
- linuxPackages_5_12.virtualboxGuestAdditions
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4.virtualboxGuestAdditions
- linuxPackages_hardened.virtualbox
- linuxPackages_hardened.virtualboxGuestAdditions
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_zen.virtualbox
- linuxPackages_zen.virtualboxGuestAdditions
- virtualbox
- virtualboxExtpack
- virtualboxHardened

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/virtualbox/guest-additions/default.nix:74:3:
```
   |
74 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/virtualbox/guest-additions/default.nix:105:3:
```
    |
105 |   installPhase = ''
    |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '<ttm/' doesn't match anything in file 'src/vboxguest-6.1.22/vboxvideo/vbox_ttm.c'
Near pkgs/applications/virtualization/virtualbox/guest-additions/default.nix:156:0:
```
    |
156 |     description = "Guest additions for VirtualBox";
    | ^
```
