From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sun, 20 Mar 2022 00:27:32 +0000
Message-ID: <121015.c1073136222@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#issuecomment-1073136222
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer master, because the manual should document the version of the code it itself came from!
> 
Agreed.

> In general, with monorepos, there is a tendency to hit issues where the mono repo in affect refers to / depends on prior versions of itself
> 


Which kind of issues do you mean exactly? I find it hard to imagine if those references are immutable and persistent.

> It's a lot of up-front the work
> 
Yes, and it sounds conceptually awfully complicated for throwing in a few links to the code.

One much simpler automation I could agree on would be to compare the contents[1] at the tip of the branch in question to contents behind the permalink, update the link if there was no change, and throw a build error otherwise to force maintainers to check for semantic consistency. I don’t know whether already or how we tell the build which branch we are currently on, though.

In any case this is optional and independent of this change right now. Nonetheless I find it too expensive to be worthwhile, as my impression is that people rather iterate over small parts incrementally, such that we can expect some manual care to be exercised. We can reconsider if someone who actually does the work (or convincingly claims to be prevented to do that work as things are) would significantly benefit from automation.

[1]: Exact contents for line references (usually preferable anyway), existing file for file references. The latter as in „the implementation can be found in `foo.nix`“.

> avoiding the damage of false out of date documentation (arguably worse that no docs at all!)
> 
What is the argument here? Some parts of the docs seem to be stale or confusing, and I’m not convinced this is worse than not having them. Disagree on the term damage, since the PR in question appears to me a niche topic. Also see my argument that permalinks stay consistent with prose by default. Semantic code changes would already require prose change. Someone implementing that prose change may as well check how recent the links are and whether they point to something appropriate. Review is also involved in this kind of sanity check.
