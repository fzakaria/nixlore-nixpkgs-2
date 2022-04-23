From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: unconditionally disable pie
Date: Sat, 23 Apr 2022 14:51:44 +0000
Message-ID: <169212.c1107515496@nixpkgs.nixlore.dev>
In-Reply-To: <169212@nixpkgs.nixlore.dev>
References: <169212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169212#issuecomment-1107515496
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ia64 is for sure not a popular hardware target. Toolchain needs very minor tweaking to get simple working binaries (I got away with 1 gcc [ifdef](https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=cef03728234644b1a9ad5bd8e94daeac8650a71b) and minimal system definition for nixpkgs) . I personally use ia64 as a cross-compilation target to occasionally debug upstream bug reports like https://gcc.gnu.org/PR65884.

Going back to `glibc` I'd say it should unconditionally disable (or enable) "pie". Removed comment seems to agree. To add a bit of weight to it `glibc`'s build system is already very aware of PIC/PIE/<default> distinction as it needs to distinguish between shared/static libraries (libc.{so,a}, libc_nonshared_a.), static/shared runtime support (crt.o/crtS.o), static-pie rtld (ld.so).

`hardeningDisable = ... ++ lib.optional stdenv.hostPlatform.isMusl "pie";` is an odd conditional.
