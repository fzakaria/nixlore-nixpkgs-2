From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Sat, 23 Jul 2022 21:10:20 +0000
Message-ID: <181943.c1193189008@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1193189008
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be ready now.

I tested a few things:
- on `x86_64-linux`:
  * `gcc` (native)
  * `pkgsMusl.hello`, `pkgsStatic.hello` (less frequent toolchains)
  * `pkgsCross.powernv.stdenv.cc`, `pkgsCross.mingw32.stdenv.cc` (cross-compiler toolchains)
  * `pkgsCross.powernv.gcc` (cross-building compilers)
 - on `x86_64-darwin`:
   * `gcc` (native)
   * `pkgsMusl.hello`, `pkgsStatic.hello` (less frequent toolchains)
   * `pkgsCross.powernv.stdenv.cc`, `pkgsCross.mingw32.stdenv.cc`, `pkgsCross.aarch64-darwin.stdenv.cc` (cross-compiler toolchains)
   * `pkgsCross.powernv.gcc` (cross-building compilers)

All cases seem to work and detect target libc features. `darwin` test was the best as it's host libc is very different from target linux libc. It made pre-existing headers mismatches very clear.
