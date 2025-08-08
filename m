From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Fri, 08 Aug 2025 17:51:38 +0000
Message-ID: <177129.c3168854976@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-3168854976
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the basic problem that makes this hard to fix is that GCC's unwind library should be linked under three different names, depending on the configuration:
1. dynamic linking `libgcc_s` (in addition to `libgcc` for other stuff)
2. static linking with a GCC that would also support dynamic linking gets `libgcc_eh` (plus `libgcc`)
3. GCC configured for static linking has monolithic `libgcc`

However, clang does not currently know how GCC was configured, so it assumes that only 1 or 2 can happen (which can be easily distinguished) and fails with nixpkgs GCC in configuration 3 (thanks to https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-1158556978 for pointing this out). I think that there are several possible ways forward:
1. Patch clang to not link `libgcc_eh` when linking statically, effectively making it always assume 1 or 3. This is easy to do and looks cleanest to me, however it does break configuration 2 (which does not happen with proper usage of the package sets, but of course abuse in the form of manually enforcing static linkage is possible).
2. Do the same, but only when `targetPlatform` is static. This has the disadvantage of rebuilding clang for static package sets, which currently does not need to happen.
3. Revert https://github.com/NixOS/nixpkgs/commit/c6dd11ca39ac87899c92b13a743f104c31cadb26, switching nixpkgs back from configuration 3 to 2 but reintroducing unused dynamic libraries.
4. Hacking around the issue by providing an empty `libgcc_eh`, either next to `libgcc` or in the clang wrapper.

I am not quite sure how https://github.com/NixOS/nixpkgs/pull/35195 fits in, since that switched from `libgcc_s` to `libgcc_eh` on dynamically linked musl. However my understanding is that dynamic linkage should use `libgcc_s`, and in fact even simple C++ programs (like `pkgsMusl.kakoune-unwrapped`) seem to be linked against two different unwind libraries (once statically against `libgcc_eh`, once dynamically against `libgcc_s` through `libstdc++`).
