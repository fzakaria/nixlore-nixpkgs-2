From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_15.libcxx: specify `LIBCXX_CXX_ABI_{LIBRARY_PATH,INCLUDE_PATHS}` for all cxxabis
Date: Tue, 04 Apr 2023 20:35:05 +0000
Message-ID: <216273.c1496571901@nixpkgs.nixlore.dev>
In-Reply-To: <216273@nixpkgs.nixlore.dev>
References: <216273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216273#issuecomment-1496571901
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I totally overlooked that. Sorry

no worries!

> Does the nixpkgs CI run global tests with the LLVM stdenv on x86_64-linux (with glibc, not with musl)? I keep running into curious issues that make it seem like the LLVM toolchain is not really tested against downstream projects. I also noticed that there is no build cache for `pkgsLLVM`.

I'm not the expert here but I believe the most testing the LLVM stdenv currently gets (outside of packages that explicitly use it in their builds) is [this](https://github.com/NixOS/nixpkgs/blob/3a2e5671843bd21ec71a8a29262a96b03bde2239/pkgs/top-level/release.nix#L218-L220) (builds the stdenv but does not use it). This PR adds the [`cc-wrapper` tests](https://github.com/NixOS/nixpkgs/blob/b2cf9511b3781b2e04bfb9d41be8c22a0ff9e5c5/pkgs/test/default.nix#L6).

> Maybe it would make sense to dogfood the LLVM toolchain to a few buildsystem packages like CMake, Meson and Bazel? The tests for such packages might be a helpful sanity check.

Definitely! `release-cross` is set up for [exactly this kind of testing](https://github.com/NixOS/nixpkgs/blob/b6e28d2a32e793a5091a871709c31e7f258d4a9d/pkgs/top-level/release-cross.nix#L24-L98) but at present (AFAIK) it does not test usage of the LLVM stdenv (i.e. `useLLVM = true` isn't in the cross system configs it tests). IIRC no channels actually block on that jobset (the health doesn't look great [either](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-evaluations)).

---

My experience matches yours: I've seen lots of breakage when trying to use the LLVM stdenvs, in their various forms; better testing seems undoubtedly valuable here.

At the moment though, I've been focusing on trying to deduplicate the LLVM package sets (which will make it a little easier to introduce tests and fix bugs and such).
