From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 16:15:30 +0000
Message-ID: <118661.c816794349@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816794349
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mind switching to a fully PR-based workflow (though I also did direct pushes for mostly small packages bumps - so basically the same as @vcunat was doing).
> 
> However I have a few notes / questions:
> 
> > It should be possible with https://github.com/tibdex/backport
> 
> Doesn't this conflict with @andir's statement regarding backports requiring a review since these can also be breaking? Also, sorry for being _that_ guy but I regularly see people criticizing the fact we're using GitHub / centralized infrastructure (and I kinda agree with that). So I'd like to raise the question whether we want to depend even more on GitHub's infrastructure, though I'm well-aware that this is an implementation-detail in this case.

Sorry, I didn't pay enough attention to see that it doesn't open a PR.

I've found https://github.com/tibdex/backport that does do what we expect (might need some tweaks, I haven't tested it).

About the GitHub "vendor lock-in": 

That's a trade-off between different resources, there's no perfect path here.

If we reuse GitHub actions, we get a lot of automation for free, if we write our own (by let's say extend ofborg) there's a lot of code to be written.

I'm not a fan of future-proofing by imposing requirements that might materialize one day. It increases the scope of work to be done. Maybe we'll stick with GitHub for another 10 years and then use something completely different, so a vendor-free solution is also useless at that point. Who knows?

If someone volunteers to take that risk, I'm up for it. But I wouldn't let the perfect be the enemy of the good here.

> > I still wonder where the idea of "just pushing a backport" is different from a change to master comes from. It might as well be a breaking change even if the commit applies. IMHO maintainers should also be involved in those and especially in stable updates. Those might each have a different impact from package to package.
> 
> Even though I mentioned that this conflicts with e.g. Domen's suggestion, I'm not sure I agree here:
> 
> When PRs are supposed to be backported, we have a `needs: port to stable`-label. Or in other words: (at least) I usually bring this topic up when a PR is open. So finding out whether it's fine to backport is already part of the "main" PR and that's why I actually consider a backport (i.e. a push to a release branch) part of the merge process.
> 
> Of course this doesn't apply to patches that are e.g. pretty huge or have non-trivial conflicts after a cherry-pick. Then a PR is obviously necessary.
> 
> > This has happened many times in the past and PRs give a chance for everyone to review things
> 
> Also I'd like to suggest to reflect our way of reviewing things:
> 
> We currently have 2.4k open PRs. I agree that it makes sense to audit changes, to check for potential breakage or bugs etc. But I don't think it helps (for newcomers and for keeping the queue under control) to leave nit-picky comments such as suggesting to write `callPackage foo/bar { }` rather than `callPackage foo/bar {}` or suggesting changes that are not related to the patch itself, but apply to (usually small) issues that happen to be in the same file.
> 
> Most of this can be automated by a tool and shouldn't require human effort. I personally think that focusing on things in changes that actually matter (well - from my PoV at least, feel free to disagree!) would make reviews more efficient and easier to justify (in contrast to "unreviewed" changes).

I 100% agree with nitpicking being the demotivator, but I'd like to keep that discussion as part of documenting the contributing guidelines, not here to prevent catch-all.
