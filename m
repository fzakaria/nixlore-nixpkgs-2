From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Mon, 21 Dec 2020 00:56:28 +0000
Message-ID: <107238.c748703020@nixpkgs.nixlore.dev>
In-Reply-To: <107238@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#issuecomment-748703020
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I don't think I really believe in a "platform vs rest" of config distinction.

> You can never link packages from two different hostPlatform's together.

But you can:

- Arm hard float with soft-float ABI exists to be compatible
- i486 -> i586 -> i686, etc.
- RISC-V's extension modes
- WASM presumably has feature flags for various draft things
- Fat binaries / bootloaders / runtime `cpuid()` type thing

True, nothing in this world has discrete interfaces. There is always a comparability relation.

> should be limited to what's needed to make a cross toolchain (arch, vendor, kernel, environment, linker, compilers, etc.).

I don't think there is a firm line where "toolchain" ends. And `isStatic` could very well influence the toolchain itself by deciding whether to build a dynamic linker.

> "stdenv" is where the stdenv adapter is applied, so it's a natural point to determine what our stdenv.mkDerivation is going to do. This would more clearly separate the stdenv toolchain from the crossSystem description.

Well, I also am not sure we we want to stick with a stdenv adapter long-term either. We could use `isStatic` with the default autoconf / cmake / meson flags just like we do with the rest of `*Platform`

-------

Finally, it's totally reasonable one would look at `stdenv.buildPlatform.isStatic` or `stdenv.targetPlatform.isStatic`, and that's a bit more cumbersome with `stdenv.isStatic`, especially because `targetPackages.stdenv.isStatic` is more likely to hit infinite recursion.
