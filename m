From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 23:25:15 +0000
Message-ID: <181802.c1186629586@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186629586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging into this; please don't be put off by my short reply below -- I have to leave the office in a few minutes so I'm going to reply to the low-hanging fruit and write a more detailed response later.

> I think it's a sign of `gcc` used to build `mpfr` was incorrectly configured to rely on `libssp` instead of using `gcc`'s codegen and libc's helper.

That would be the bootstrap-tools compiler.  [Here](https://hydra.nixos.org/build/172142499) is the Hydra build that created it.  You can replicate that build with

```
git switch --detach 49a83445c28c4ffb8a1a90a1f68e6150ea48893b
nix build -f . -L pkgsCross.powernv.stdenvBootstrapTools
```

The special `libmpfr` (with `pname="libmpfr-stage3"` to distinguish it from "normal libmpfr" ever since 02630180fad510ee877fa51112b7c7b230ef2f13) which supplies `libmpfr.a` is compiled by the `gcc` which is in the bootstrap-tools.  That `libmpfr.a` then gets linked into the final `stdenv.cc`.

> Does current nixpkgs master fail as is on bootstrap?

Correct.  With current nixpkgs master on a powerpc64le machine, `nix build -f . -L stdenv` will fail with the link error mentioned earlier.  It sounds like you have access to powerpc64le hardware; if not, let me know where I can find a plausibly-valid SSH key of yours and I'll give you a login on one.

> I think it means bootstrap-tools's gcc needs a fix. Do you know how it was built? Cross-compiled or built natively?

The bootstrap-files gcc is definitely cross-compiled for all non-{x86_64,arm64} `hostPlatform`s.

> The problem here is presence of `__stack_chk_guard` in generated code.

I've noticed that relocs for `__stack_chk_guard` are also present in the "special" libmpfr-stage3 package on aarch64 (but not on x86_64).  Yet for some reason there is no problem there.   As I understand it the exact mechanism used to implement this feature is highly platform-specific.  But I don't really know a whole lot about the gory details of `-fstack-protector`.

> Confirmed it's an instance of #113977 :

Hey, that's a great find!  But FWIW the PR that closes that bug, #141448, does exactly the same thing that this PR does -- disable `-fstack-protector` on powerpc64le. :)

> A side-effect of missing glibc version detection:
> `gcc-debug-powerpc64le-unknown-linux-gnu> checking for target glibc version... 0.0

Interesting.  I'll look into this, and #113977, in more detail either tonight or tomorrow.  Nice find!
