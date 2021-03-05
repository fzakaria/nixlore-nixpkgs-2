From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 05 Mar 2021 01:52:31 +0000
Message-ID: <105026.c791084206@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-791084206
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's `cctools-973.0.1` here:

* https://opensource.apple.com/source/cctools/

The tarball for it is here (not linked from anywhere):

* https://opensource.apple.com/tarballs/cctools/cctools-973.0.1.tar.gz

After some digging it seems like `cctools` for arm64 really wants to use `clang` for `as`, but we disabled it in #51881. I've tried doing what @matthewbauer suggested back then (https://github.com/NixOS/nixpkgs/pull/51881#issuecomment-446366327) but it didn't go as well as I hoped:

* `openblas` had valid signatures in tests, which failed to run nonetheless (edit: broken signature on `libgcc_s`)
* `liblapack` had some assembly errors (edit: disabling `stackprotector` helped)
* there were tons of warnings about `argument unused during compilation` for `-iframework` and `-system`
