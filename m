From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Sun, 27 Aug 2023 14:12:19 +0000
Message-ID: <242666.c1694679133@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1694679133
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am used to [MacPorts](https://www.macports.org/) I am not certain that the last assumption in your original post can be done.

Why not? That’s how things work on Darwin normally outside of nixpkgs. An application can link a framework regardless of which SDK was used to build it as long as any common dependencies are shared (e.g., they link the same zlib, libxml2, etc).

MoltenVK is my go-to example because it supports 10.11 at runtime even though it cannot be built with older SDKs. It currently builds with the 11.0 SDK, but it really should be built with the 13.3 one. Xcode 11 support was [recently dropped][xcode-11-mvk] from MoltenVK. It’s only a matter of time before it no longer builds with any SDK in nixpkgs (without #229210).

> Macports works and can provide current builds going back to Tiger (10.4) in some cases. The limit tends to be what upstream does.
> 
> What they do is for each different version of OSX/macOS they use a different version of Xcode and Apple libraries including clang. The downside is that you need separate builds for each OS version and probaly separate builder machines for each version ie you build for version X on a version X machine - that is probaly doable with virtual machines now, just requires a lot more compute and storage.

I like MacPorts, but that approach isn’t feasible for nixpkgs. There already are not enough Darwin  builders, and many Linux maintainers have no access to Darwin hardware. If they had to make sure packages built across a matrix of platforms, I fear even fewer would bother. The pool of active Darwin maintainers is also pretty small. I expect it’d be a recipe for bitrot. 😕

> In general this makes sense to me as each version of macOS has a different stdenv.

The only things used from the system are the libc and system frameworks (because there is no other way). The system libc++ is not used nor is Apple’s toolchain (except¹ for cctools and ld64, which are built from source). nixpkgs builds LLVM from upstream (not Apple’s fork but upstream LLVM) and uses that with the SDK headers and stubs to build packages.

Theoretically, this setup should allow cross-compilation to Darwin. It’s not there yet. Currently, only x86_64-darwin to aarch64-darwin works (and static compilation on aarch64-darwin).

[xcode-11-mvk]: https://github.com/KhronosGroup/MoltenVK/commit/f6ba6f2dcc56ddbf399b24ebee5bb2282bfb9953

---

¹ I started replacing cctools with equivalents from LLVM as part of the Darwin stdenv rework. Eventually, it might be possible to drop Apple’s tools and make Darwin a `useLLVM` platform. We’re not there yet. I’d like to see if it lld 18 can be used to link the stdenv when it’s bumped against next year. I tried it with lld 16, but it fails linking the x86_64-darwin stdenv.
