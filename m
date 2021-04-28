From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 28 Apr 2021 15:43:35 +0000
Message-ID: <114828.c828561843@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-828561843
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK that's not possible (the tarballs are release assets, so we'd have to generate them manually for non-releases - which is of course possible but I don't see how this would be a good idea).

It's possible to delete stuff at fetch time in
https://github.com/NixOS/nixpkgs/blob/50a11f4f4301b9b4cb1f3041fca4f2e71a73d4a5/pkgs/build-support/fetchzip/default.nix#L14
but that's quiet annoying, and I can't think of a time we bumped the fetched sources individually.

So I relent, it's fine to fetch everything at once and then split up.

> Upstream switched to the mono repository layout so I don't see why we should continue using our hacks for combining individual tarballs to fix builds.

We can do `src = runCommand "${pname}-src}" {} "take just what we need from ${src}";`

Maybe we should also apply patches in the source post-processing derivations too.

> IMO we should avoid patches as much as possible and I don't really see the rebuilds problem (we can still use the patch phase as usual).

Yes, per project patching is good.

> Maybe that's the actual problem (i.e. that we wouldn't know which packages we need to patch)? With upstream transitioning more and more to the mono repository layout I don't see how this'll be easily avoidable.

Upstream still aims to support separate builds. I think they CI for it too. If we whitelist the source subdirs as described above to replicate how individual tarballs were combined previously, it should be fine.

> Anyway, should I read this as a veto against #120780 or not?

Well I think there's still good stuff in there even if you do change to this approach? I'm thinking let's land https://github.com/NixOS/nixpkgs/pull/111487 next and then redo #120780 in light of this and matching the general normalization I did in that. I'm happy to help out.
