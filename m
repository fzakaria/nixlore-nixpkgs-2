From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some firmware packages timestamped with 1980 in iso_minimal
Date: Wed, 02 Jun 2021 14:04:05 +0000
Message-ID: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce building nixos-minimal-21.05.596.3a2e0c36e79-x86_64-linux.iso .

When I mount the `nix-store.squashfs` inside the `iso`, the contents appear to be the same (nix-hash `99d5f8add79590e77015c51bb7101dac`), but the `nix-store.squashfs` files themselves differ. The first difference seems to be near the start of the file:
```
3,6c3,6
< 00000020  91 16 7e 05 0c 00 00 00  ca e0 b9 26 00 00 00 00  |..~........&....|
< 00000030  c2 e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
< 00000040  ba b8 9d 26 00 00 00 00  b6 c4 a9 26 00 00 00 00  |...&.......&....|
< 00000050  9e 07 b8 26 00 00 00 00  74 dd b9 26 00 00 00 00  |...&....t..&....|
---
> 00000020  91 16 da 05 0c 00 00 00  f2 e0 b9 26 00 00 00 00  |...........&....|
> 00000030  ea e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
> 00000040  ba b8 9d 26 00 00 00 00  12 c5 a9 26 00 00 00 00  |...&.......&....|
> 00000050  12 08 b8 26 00 00 00 00  9c dd b9 26 00 00 00 00  |...&.......&....|
```
I think this is using `mksquashfs` from https://github.com/plougher/squashfs-tools as invoked from `nixos/lib/make-squashfs.nix`, so it should have the fix from #114454, but I haven't double-checked yet.

/cc @plougher

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125380
