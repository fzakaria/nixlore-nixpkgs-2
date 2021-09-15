From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: stale cache files resulting from setting mtime=1 with new julia packaging
Date: Wed, 15 Sep 2021 04:26:00 +0000
Message-ID: <137926.c919689447@nixpkgs.nixlore.dev>
In-Reply-To: <137926@nixpkgs.nixlore.dev>
References: <137926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137926#issuecomment-919689447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 14 Sep 2021, Colin Summers wrote:
> 
> @ninjin I know we've spoken about this a few times before. Unfortunately, the Julia slack recently switched to the free edition so we lost our conversation history. Previously there was this patch [1] which presumably addressed this bug (cannot currently test since the compiled-from-source version of Julia is broken which prompted the recent change to julia-bin). I think the folks over at julialang/julia would consider this a bug so I'll file an issue over there and link it. I don't see a way to fix it in nixpkgs since we switched to using the upstream precompiled binaries.

[1]: https://raw.githubusercontent.com/NixOS/nixpkgs/d51713378b62d32bd63466023308e6615cb5bedc/pkgs/development/compilers/julia/allow_nix_mtime.patch

Yes, I recall this discussion over on the Julia Slack. This is indeed a bug, but one that we can remedy in Nixpkgs (although I certainly would prefer if Julia changed their code upstream not to rely on timestamps as that comes with its own set of additional problems). I am not a maintainer for the Nixpkgs Julia source builds, but for the source builds fixing the bug would be as easy as to revert this commit [2] (on a largely unrelated note, if someone is willing to lift patches from my Julia fork [3], you can build Julia from source using dependencies provided by BinaryBuilder to compensate for where we currently have issues building Julia from source).

[2]: https://github.com/NixOS/nixpkgs/commit/4c97cf823f025cfee3f8c2fc028ca0c0ab3369f2
[3]: https://git.sr.ht/~ninjin/julia-nix

Now, for the patched precompiled binaries (that I am a maintainer for), I am pretty certain as I said over on the Julia Slack that they can be fixed by incorporating the very same patch. All we should need to do is to rebuild Julia’s base image, which (while a bit verbose in terms of code) is not difficult and I have this rebuild working since this spring since it would be necessary for more involved patching such as getting `Pkg.jl` to play nice with NixOS. If someone wants to take a stab at this, poke me and I am happy to push this branch somewhere public. Not sure when I will get around to pushing this myself, but it is at least likely to happen before the 21.11 cut-off.

A few side notes. It is not true that “we switched to using the upstream precompiled binaries” (I mean, `julia` still points to the source builds…), the source and binary-based packages coexist and are not at odds with each other as they have different strengths and weaknesses from the point of view of maintainers and end users.

Edit: The lack of Markdown support for e-mail replies gets me *every* time.
