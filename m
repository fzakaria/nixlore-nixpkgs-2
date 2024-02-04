From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sun, 04 Feb 2024 12:52:59 +0000
Message-ID: <226339.c1925738863@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1925738863
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: I've gotten back to fixing this bug - currently I've narrowed the issue down to this place:

https://github.com/NixOS/patchelf/blob/7c2f768bf9601268a4e71c2ebe91e2011918a70f/src/patchelf.cc#L1294

... which doesn't implement support for rewriting values other than `STT_SECTION` - in the case of `libnode.so` (which is the reason pcloud doesn't start) the issue is that extending its `RPATH` causes the `.rodata` section to get relocated _without_ updating other references that point into this section (or at least that's my hunch and that's what inspecting with `eu-elflint` suggests).

I think this used not to be a problem before https://github.com/NixOS/nixpkgs/pull/209870 got merged, because that change made `autoPatchelfHook` notice `libnode.so` depends on `libgcc_s.so.1` and so now it tries to include `/nix/store/blahblah-libgcc/lib` in `libnode.so`'s `RPATH`, triggering the unimplemented patching code in `patchelf` (but that change itself is alright, it's `patchelf` which is the culprit here).

tl;dr when building pcloud, patchelf modifies pcloud's libraries (shuffling stuff in the memory), but then forgets to update other parts of binary, which continue to refer to the older memory addresses instead of the new ones - this causes sigsegv when trying to start the app

I'll report back once I have more information.

Related:
- https://github.com/NixOS/patchelf/issues/75 (2016, wow!)
- https://github.com/NixOS/patchelf/issues/531
- https://github.com/NixOS/patchelf/issues/482
- https://github.com/NixOS/patchelf/issues/520 (probably, but feels a bit different)

## Progress

Patch is ready!
https://github.com/NixOS/patchelf/pull/544
