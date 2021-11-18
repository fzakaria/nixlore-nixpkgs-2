From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Thu, 18 Nov 2021 20:26:31 +0000
Message-ID: <146382.c973234292@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-973234292
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anecdotally I tried to disable lto with ltoSupport = false and got working firefox (but I suspect it also flips to gcc in that case). Would be nice if ltoSupport controlled just lto aspect and not the rest of toolchain.

Although using `gcc` is possible for LTO ultimately it complicates the expression and deviates from upstream. When I implemented support for LTO, I think it was agreed upon that we should try to follow upstream as close as possible. Hence `ltoSupport` enforcing `clang` and `lld`. The reduced maintenance burden of having to test more configurations was also a plus. That being said it would be nice if someone wants to take on that burden and expand the LTO support to be more general (and maintain it).

The end goal was to actually change `ltoSupport = false` to build to using `clang` too but allow the native system linker. I never got around to implementing that. The reasoning being upstream tests vigorously against `clang`.

This is speculation on my part but I think a point of interest here is Firefox now builds against `libstdcxx` instead of `libcxx`. Building with `libcxx` was never a requirement for LTO but a side effect of the old `lldClang` stdenv. At the time `lld` did not have a proper nixpkgs wrapper script and was unable to be used outside of it. (On a side note, `lldClang` for some reason had issues during linking with `libcxx` not being configured to pull in LLVM's `libunwind` hence the `NIX_LDFLAGS` workaround. It can be removed now since `libstdcxx` is being used.)

`firefox-bin` reports (about:buildconfig) being built with LLVM 12 and rustc 1.55 so this might be a new bug introduced with LLVM 13 or the newer rustc. A definitive way to test if it is a bug in the switch to `libstdcxx` would be keeping the same firefox version and having f857492a193ead51cc40d2f453fde94168bf3ddc applied (so `libstdcxx` is used) but change the underlying LLVM and rustc versions to 12 and 1.55 respectively.

If the crash goes away then it is tied to the LLVM and rustc version if not then something wrong is happening when using `libstdcxx`.
