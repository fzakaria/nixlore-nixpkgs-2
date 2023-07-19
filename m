From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static link failure with LLVM, RISCV cross-compilation
Date: Wed, 19 Jul 2023 03:59:36 +0000
Message-ID: <244232.c1641377683@nixpkgs.nixlore.dev>
In-Reply-To: <244232@nixpkgs.nixlore.dev>
References: <244232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244232#issuecomment-1641377683
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this has gotten me too. The static library for glibc is in a separate output, and that's missing due to a typo in the `makeStaticBinaries` adapter. `libc` should be `glibc` https://github.com/NixOS/nixpkgs/blob/8613c713110a1e4ecc3265c0557a0db5e08d9b27/pkgs/stdenv/adapters.nix#L70
