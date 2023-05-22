From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Mon, 22 May 2023 09:00:41 +0000
Message-ID: <232861.c1556829418@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1556829418
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't "enable Rust" at all.

Yeah, sorry. I adjusted the title.

> If you want to add Rust support for kernels to Nixpkgs, just add the dependencies normally.

Yes, I already thought so. You mean that passing specific versions of rustc and rust-bindgen should instead work like this:

```diff
diff --cc pkgs/os-specific/linux/kernel/manual-config.nix
index b238f169bf1,1ac47586f4f..00000000000
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@@ -1,6 -1,6 +1,5 @@@
 -{ lib, stdenv, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
 -, libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole
 -, fetchpatch
 +{ lib, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
- , libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole
- , rustc, rust-bindgen
++, libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole, rustc, rust-bindgen
  }:
```

```nix
let
  manualConfig = pkgs.linuxKernel.manualConfig.override ({
   # use specific versions as recommended by the ./scripts/rust_is_available.sh script
    inherit rustc;
    inherit rust-bindgen;
  });
in
manualConfig { /* ... */ }
```

do I understand you correctly?
