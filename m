From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Thu, 17 Aug 2023 19:39:29 +0000
Message-ID: <247475.c1682856172@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1682856172
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we moved to fast here, if anything we moved slower than usual. #188777, #204841, #211290

I don't understand what are you referring at. Those are initialization PRs, not stable bumps.

Just to make it **clear** : I am completely fine and I encourage packaging the newest versions of Nix as soon as they are tagged.

I am not comfortable with moving `nixVersions.stable` too quickly, what you cited is not relevant to that point.

> We can always revert and try again if necessary. #212010, #212769

Yes, but reverting will not fix broken systems of people who cannot upgrade anymore because they do not have the knowledge to revert their Nix version.

This happens more often than you may believe and yes, people follows unstable closely and can get caught in the changes.

The worse about it is that NixOS is an operating system built around Nix, you can imagine that assisting someone with a broken Nix can become much harder than a lot of community support requests we have to deal on a daily basis.

So reverting is clearly not a solution here, `nixVersions.unstable` should ideally catch those or we should give enough time to explore the whole surface.

> 
> 2.17.0 was cut three weeks ago and added to nixpkgs the following day. This PR was opened two weeks after that and merged a week later.
> 
> I think waiting half of the six week nix tag cycle to bump the default in nixpkgs is sufficient, if it isn't then perhaps people should be testing against master of the nix repo and not waiting for a new tag.

Who are "people" you are mentioning in "should be testing against master of the Nix repo", are you suggesting to push the maintenance burden on every consumers? That's not realistic given the nature of Nix breakages, it's not necessarily only external projects, it is sometimes Nix features in conjunction with trivial external projects, etc.

This does not really make sense to me. As long as Nix, the package manager, cannot really have releases which can be trusted right away because the integration / regression testing story is still being developed (and to be clear: I know how super hard the work can be for Nix developers and I am grateful for what is there right now), we have to take into account those facts in a realistic way and provide a sensible path for all the users out there.

For people who wants to live on the bleeding bleeding edge, `nixVersions.unstable` exist for this. `nixVersions.stable` should aim an **extremely** stable Nix version and change should be given a lot of time for testing.

That's my only point. 3 weeks is clearly not enough, people cannot switch immediately what they are doing to work on the newest Nix release, they cannot keep track of master all the time, etc. If we had release candidates, that would be another story, but release candidates are not a thing again, so let's not suggest more maintenance burden to people doing all their best.

Let's just be patient and provide slower paths even it ends up in everyone not getting the newest shiny feature that the newest Nix release has, IMHO, this is important because then we show **mindfulness** to our users.
