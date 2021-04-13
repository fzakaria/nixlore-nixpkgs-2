From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 13 Apr 2021 15:44:59 +0000
Message-ID: <117881.c818839955@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-818839955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 29 Mar 2021, Jim Garrison wrote:
> 
> LTS releases are not interchangeable, and the [release process](https://julialang.org/blog/2019/08/release-process/#long_term_support) leaves open the possibility that there might be multiple LTS versions worth using at a given time.  With regard to linux kernel packages, `lts` is not even part of the name -- instead, the current supported versions are given (e.g. `linux_4_19`).  Why do something different for julia?

The stable/LTS terminology is what Julia officially uses and will therefore in my mind also be what our users would expect (see for example the downloads page [1]). Given my connection within the Julia community I can say almost for certain that `release-1.0` will be dropped as an LTS branch the moment a new one is designated given the amount of energy it is taking to support a branch that is about three years old at this point. I am also not sure where in the release process blog post there is an indication of multiple parallel LTS branches, but it could be that my head is a bit too heavy after midnight or that I am reading it wrong.

[1]: https://julialang.org/downloads

> I am glad to hear people are interested in maintaining julia/nix; thank you too for adding yourself to the maintainers in this PR.

Happy to do my part for the community. I have to admit though that Julia is a one heck of a step “up” from something as small and compartmentalised as fdm that was the only thing I have maintained up until now.

I have pushed changes restoring the “numbered” aliases and also an expression for `julia_16` with the test suite passing. Lastly, I took the liberty of dropping `julia_15` given how slow I have been to get this through the door I really did not think it was sane to try to “backport” what I did to get `julia_16` working to unbreak `julia_15`.

@samuela and @cstich: With your #118000 and #118483 I suspect you are among a selected few that have taken a stab at packaging v1.6.0 and I would deeply appreciate if you have the time to look at my attempt here. General comments would also be welcome and I will go in and highlight some parts which I am unsure if they are “best practices”. Lastly, I am mildly terrified over what will come out of the CI for `julia_16` on macOS.

On a mildly related note, something else to come out of this is a set of patches to build Julia with Binary Builder if you want to hack on Julia itself under NixOS. Have a look at the `master` branch for my fork below:

    https://sr.ht/~ninjin/julia-nix
