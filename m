From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.scandir: test failures on aarch64-darwin
Date: Fri, 30 Sep 2022 20:14:29 +0000
Message-ID: <156807.c1263981117@nixpkgs.nixlore.dev>
In-Reply-To: <156807@nixpkgs.nixlore.dev>
References: <156807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156807#issuecomment-1263981117
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is an upstream bug specific to aarch64-darwin, and not something Nix-specific.

The library calls `opendir`/`readdir` using FFI, and tries to parse a `struct dirent`. It has some variants for layout defined here: https://github.com/benhoyt/scandir/blob/34a0cc1dd2b8f31d6f8a859db7b287c491f50fd9/scandir.py#L417-L442

On Darwin, `sys/dirent.h` defines variants for 32-bit and 64-bit inodes, and it looks like only the 64-bit variant is available on aarch64. This happens via the define of `__DARWIN_ONLY_64_BIT_INO_T` in `sys/cdefs.h`. The scandir code always assumes 32-bit on Darwin, though.
