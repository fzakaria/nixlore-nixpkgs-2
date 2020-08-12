From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Wed, 12 Aug 2020 08:27:58 +0000
Message-ID: <91930.c672730219@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-672730219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no interest wasting time working around bugs that authors tried to spare me by specifying precise versions.

I see. You are talking about "authors" of Nixpkgs' expressions? I'm still a bit perplexed, as I earlier said, and correct me if I'm wrong: `python setup.py` should fail if `==` is used in `setup.py`, and the exact version is not available. Sometimes ([e.g](https://github.com/ju1m/nixpkgs/blob/d8f46b9da0cb9a08e0b278b8e77f327dce7cdb77/pkgs/applications/networking/p2p/stig/default.nix#L19-L27)), we do hardcode such version requirement changes in our expressions, but hopefully that's done only when it's justified.

> It seems a sort of cognitive dissonance in our next community that we all care so deeply about reproducible builds, but for convenience often disregard the officially supported dependencies.

I agree (maybe a bit [related](https://github.com/NixOS/rfcs/pull/74)). Generally I think, every dep's version related issue should be handled by someone like you, who's familiar with python packages you use. I'd at least (open PRs) to fix the issues I encounter :).

> Pkg.add is mostly declarative. Of course, Julia is constantly re-compiling code, and until there is true support for precompilation, I don’t see how it’s possible to use nix store.

I see. I guess the situation is more complex than I thought, but I don't think I'd be able to form a strong opinion until I'll get a Julia interpreter from an expression I'm satisfied with.

> hub.packtpub.com/julia-co-creator-jeff-bezanson-on-whats-wrong-with-julialang-and-how-to-tackle-issues-like-modularity-and-extension

Thanks for the link :).
