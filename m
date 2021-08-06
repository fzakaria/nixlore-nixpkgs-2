From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: introduce packages argument
Date: Fri, 06 Aug 2021 07:43:27 +0000
Message-ID: <122180.c894070894@nixpkgs.nixlore.dev>
In-Reply-To: <122180@nixpkgs.nixlore.dev>
References: <122180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122180#issuecomment-894070894
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to request some clarification. As someone who enjoys popping up a cross-compilation `mkShell` from time to time to play with things, this struck me as weird, as `mkShell` is only a `mkDerivation` that can't be built:

> The distinction between the inputs doesn't really make sense in the
> `mkShell` context.

Whereas this one seems to be at odds with a lot of what I've been doing

> Technically speaking, we should be using the
> `nativeBuildInputs` most of the time.

After giving it some thought, I think maybe `mkShell` has a few competing use cases that should be handled separately.

- Providing libraries for a development environment
- Providing build tools for a development environment
- Providing programs for the user to run in a shell environment

It seems that the first two cases are already handled by `buildInputs`, `nativeBuildInputs`. (The other more advanced, so to speak, `depsFooBar` parameters can be used if needed). They are the same as the ones used in `stdenv.mkDerivation`, requires no additional effort to learn if you already knew `mkDerivation`, and matches up with the idea of 'runtime' and 'build-time' dependencies quite well.

The last use case, however, seems to be the one this PR focuses on, like a `nix-shell -p`. The user here has no intention of using the `mkShell` as an environment for compiling/building anything, and just needs a shell with some packages provided.

Is that a correct understanding of the purpose of this pull request?

---

Additionally, there may be the slight issue that the various `nativeBuildInputs` etc only work when the packages are passed in by `callPackage`. Otherwise they are all handled as if they were `buildInputs`. I'm wondering if this one is relevant to the claim that 'the disctinction between the inputs doesn't really make sense in the `mkShell` context'.
