From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: warn that NIX_CFLAGS_COMPILE will break the build
Date: Wed, 07 Dec 2022 02:18:29 +0000
Message-ID: <204694.c1340282375@nixpkgs.nixlore.dev>
In-Reply-To: <204694@nixpkgs.nixlore.dev>
References: <204694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204694#issuecomment-1340282375
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the root cause: upstream stopped shipping the `.policy` files with the source.

Generating the `.policy` files at build time meand that this package uses both `gcc` (mostly) and `clang` (in `build.rs`, to generate the `constants.json` file by running some python scripts on the LLVM IR).  This is the only package I know of that uses both.

GCC and Clang disagree on what names to use for a lot of the ARM-specific flags, so I maintain two sets of flags and pick one or the other based on which C compiler a package uses.  Unfortunately Nixpkgs doesn't seem to provide any way to indicate that certain flags in `NIX_CFLAGS_COMPILE` are gcc-only or clang-only.

Ugh.

PS it is unreasonably difficult to get `cargo` to not discard the stderr from subprocesses of `build.rs`. :frowning_face:
