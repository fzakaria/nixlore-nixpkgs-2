From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not add an efi boot entry
Date: Mon, 05 Jul 2021 21:49:00 +0000
Message-ID: <127827.c874342786@nixpkgs.nixlore.dev>
In-Reply-To: <127827@nixpkgs.nixlore.dev>
References: <127827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127827#issuecomment-874342786
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  can confirm this bug. I just ran into the issue changing the boot partition to a different drive.

I first changed the `/boot` partition configuration, did `nixos-rebuild switch`, confirmed the new boot was mounted and empty, then did `nixos-rebuild --install-bootloader switch` which installed the nixos generations, etc., but not BOOTX64.EFI, etc. I fixed this with a manual `bootctl install`.

```
$ nixos-version
20.09.3951.bba3474a579 (Nightingale)
```
