From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Fri, 26 May 2023 21:18:43 +0000
Message-ID: <234034.c1564967253@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1564967253
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is directBoot not a trivial `boot.loader` implementation? Shouldn't it be under `boot.loader` instead of `virtualisation`? I'll happily accept a clear answer, and I think the answer would be worth documenting.

Two things: directBoot is a QEMU specific feature: https://qemu-project.gitlab.io/qemu/system/linuxboot.html

Otherwise, under **UEFI**, you maybe meant:

```bash
cp $kernel $esp/EFI/BOOT$ARCH.efi
cp $initrd $esp/the/right/location
${pkgs.efivar}/bin/efivar --import=$LOAD_OPTIONS
```

where `$LOAD_OPTIONS` is the right command line.

Or building an UKI and pushing it in the EFI fallback location.
