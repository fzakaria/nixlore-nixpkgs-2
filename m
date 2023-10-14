From: "ajbouh" <ajbouh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: qemu does not build with vmnet support
Date: Sat, 14 Oct 2023 19:19:17 +0000
Message-ID: <195459.c1763143049@nixpkgs.nixlore.dev>
In-Reply-To: <195459@nixpkgs.nixlore.dev>
References: <195459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195459#issuecomment-1763143049
X-GitHub-Login: ajbouh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a chance this has this regressed?

```
$ qemu-system-x86_64 -help | grep vmnet
$ qemu-system-x86_64 -version
QEMU emulator version 8.1.1
Copyright (c) 2003-2023 Fabrice Bellard and the QEMU Project developers
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.0.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

When I look at the build logs for the qemu, I see:
```
$ nix --extra-experimental-features 'nix-command flakes' log --store https://cache.nixos.org /nix/store/xxszflxbwz0wxbff2rs68vzy8wnqvqc3-qemu-8.1.1/

...

Run-time dependency appleframeworks found: YES (vmnet)
Header "vmnet/vmnet.h" has symbol "VMNET_BRIDGED_MODE" with dependency appleframeworks: NO
../meson.build:917: WARNING: vmnet.framework API is outdated, disabling

...
```
