From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apple-m1 compiler optimisations for aarch64-darwin?
Date: Wed, 30 Mar 2022 10:40:46 +0000
Message-ID: <166401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166401
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/dd697d414853a99d0d5f05ee23430923c6da1176/lib/systems/platforms.nix#L393-L398

adds inappropriate `arch` args for apple-m1. According to Apple clang, `arch = "armv8.5a+fp-armv8+neon+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+zcm+zcz+fullfp16+sm4+sha3+sha2+aes";`.

(The string isn't even correct for `apple-13` AFAICT, it's `armv8.4a`.)

Is there any reason against setting `arch` to the string above?

Secondly, is there any reason against setting `cpu = "apple-m1";` once llvm12 is default? llvm11 doesn't support that cpu type; what would happen if a package's llvm was overridden to be llvm11?

cc @thefloweringash @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166401
