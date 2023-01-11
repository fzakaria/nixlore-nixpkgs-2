From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 22:02:47 +0000
Message-ID: <210112.c1379542735@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379542735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause:

- glibc commit [9d79e0377b08773ec4f7ec38479b1563606f7ef7](https://sourceware.org/git/?p=glibc.git;a=commit;h=9d79e0377b08773ec4f7ec38479b1563606f7ef7)
  - moved the stack unwinder out of `glibc`
  - replaced the compiler-agnostic implementation of `pthread_cancel()` with one that uses the stack unwinder
  - added a `dlopen("libgcc_s")` to access the unwinder

If killing threads needs compiler-specific information (which it probably does), what's supposed to happen when you compile two `.o` files, one with `clang` and one with `gcc`, link them together, and call `pthread_kill()`?  Which compiler's unwinder should it use?

If `libgcc_s`'s unwinder works on any compiler's binaries (using dwarf2 data?) then it ought to be its own library, separate from `gcc`.
