From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.mingw32.stdenv.cc provides slightly incomplete linking environment: `cannot find -lmcfgthread`
Date: Fri, 28 Mar 2025 14:31:08 +0000
Message-ID: <156343.c2761534793@nixpkgs.nixlore.dev>
In-Reply-To: <156343@nixpkgs.nixlore.dev>
References: <156343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156343#issuecomment-2761534793
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KingKrouch You seem to be hitting an unrelated libstdc++ bug involving static linking and C++23, <https://gcc.gnu.org/bugzilla/show_bug.cgi?id=110572>. Per the links in the header there, workarounds include compiling your own code with `-D__GXX_TYPEINFO_EQUALITY_INLINE=0` or recompiling libstdc++ with `-D__GXX_TYPEINFO_EQUALITY_INLINE=1` (e.g. using the [patch from w64devkit](https://github.com/skeeto/w64devkit/commit/2c4494a66d383823692061a41837998807e1b53e)), though I don’t currently have the energy to figure out how to do the latter in Nixpkgs (something something overrideAttrs for GCC probably).
>
> On an unrelated note, your derivation seems to be a bit confused: you’re defining your own `pkgsCross` package set *and* using the Nixpkgs-provided `pkgs.pkgsCross.mingwW64` at the same time, pulling in the cross-compiler from the latter into a stdenv from the former. I don’t know if that’ll really break anything, as such, but on general principles it’d probably better to stick to one of those (and remove the explicit GCC dep, as stdenv should have one already given you’re not using stdenvNoCC).
>
> Finally, I think we can now say your issues aren’t related to the mcfgthreads bug, so please move this discussion to Discourse or somewhere else (Matrix?) where it’d be on topic.

Thank you! I'll keep this in mind next time!
