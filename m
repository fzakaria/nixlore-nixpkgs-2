From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange undefined symbol error under unknown circumstances
Date: Sun, 30 Aug 2020 04:19:16 +0000
Message-ID: <96654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96654
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm creating this issue for posterity because historically other people seem to have had a similar error message, but noone was able to say anything useful. I'm not sure yet where this should go, so I'm filing it under nixpkgs.

A user had this error running some binary, after patchelf-ing it. Reportedly it worked before the patchelf, though that seems odd - or missing some details, given that binaries wont work out of the box on NixOS.

The error:
```
 /nix/store/cwkw2zw9sbpdgpsiir1ng24ybr22figc-esp32-toolchain-4.1/bin/.xtensa-esp32-elf-gcc-unwrapped: symbol lookup error: /nix/store/cwkw2zw9sbpdgpsiir1ng24ybr22figc-esp32-toolchain-4.1/bin/.xtensa-esp32-elf-gcc-unwrapped: undefined symbol: , version GLIBC_2.2.5
```
The peculiarity is that no symbol name is reported.

The dynamic linker code corresponding to this snippet is: https://github.com/bminor/glibc/blob/master/elf/dl-lookup.c#L865-L875

Are symbol names like "@@GLIBC_2.2.5" possible?
I don't see anything like that in `nm $(which ps) | grep "@@GLIBC_2.2.5" | less`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96654
