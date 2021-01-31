From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 15:24:51 +0000
Message-ID: <111375.c770399299@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#issuecomment-770399299
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out your branch and tried to build a single derivation but it still fails.
```console
$ git log -1
commit 5794ba8b652b862f19b0662acb7dabe37c0535ef (HEAD -> fix-zfs-path-sanitizer-patch, refs/nixpkgs-review/1)
Author: Philipp Mildenberger <philipp.mildenberger@koeln.de>
Date:   Sun Jan 31 02:00:06 2021 +0100

    zfs: fix zfs legacy mount
    
    Closes #110376
$ nix-build -A zfs
these 2 derivations will be built:
  /nix/store/qg2803fwr0fvg6k2cdvb58vm4ggkh2f6-03f036cbccdd8699f5fe8540ef317595a35bceb8.patch.drv
  /nix/store/xnmc86mn26idv3gjhyc2gjn52vfn5hhh-zfs-user-2.0.1.drv
building '/nix/store/qg2803fwr0fvg6k2cdvb58vm4ggkh2f6-03f036cbccdd8699f5fe8540ef317595a35bceb8.patch.drv'...

trying https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3594  100  3594    0     0  18151      0 --:--:-- --:--:-- --:--:-- 18060
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/qg2803fwr0fvg6k2cdvb58vm4ggkh2f6-03f036cbccdd8699f5fe8540ef317595a35bceb8.patch.drv':
  specified: sha256-grrxQdmoUgpFpzYtSP7c2tLhQn+gmFwl06+VCqlHVyw=
     got:    sha256-wVe7tlUaTnIMP6ugBeG3LkaS0wTG/14OaFaRvUcZfco=
error: --- Error -------------------------------------------------------------------------------------- nix-build
1 dependencies of derivation '/nix/store/xnmc86mn26idv3gjhyc2gjn52vfn5hhh-zfs-user-2.0.1.drv' failed to build
```
Maybe somebody else can reproduce.  Here is the output of `nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2787.6e7f25001fe (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `""`
 - nixpkgs: `/etc/channels/nixos`
