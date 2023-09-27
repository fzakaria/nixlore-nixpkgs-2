From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 16:11:34 +0000
Message-ID: <257651.c1737697949@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651#issuecomment-1737697949
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think we should support any single corporate platforms in that way. Ideally we would instead have some pub sub infrastructure, that every interested party can use. This should be possible, since pushes to the nixos* branches are triggered by hydra finishing evaluations.
> 
> I think that makes sense and I agree in general. Also, though, I don't think that making a GitHub Workflow is a super special arrangement that is very exclusive: other projects could submit an action to run, too. There's a point where this actually does become a burden, and a pub-sub setup would make for a good improvement there. Is 1 action the threshold for it being a burden?

While I agree that we could theoretically accept this workflow in this specific instance, this sets a "bad" precedent for similar situations in the future, for which, we may not have time to deal with.

This is very much a policy discussion on how do we want to organize this type of infrastructure, and I wonder if the time spent figuring out the policy would not be the same time we would spend just building the pub/sub thingies to unblock you and everyone on this type of stuff.

And I do understand that this is kind of saying "let's fix Hydra first or let's fix X first then do Y" and I acknowledge your efforts into maintaining those and working in those areas. Nevertheless, I still think this is a worthy goal to pursue to make it nicer for everyone and sustainable. And by that, I mean I know you folks would come to fix things in nixpkgs if needed, but we cannot expect everyone that would benefit from a temporary arrangement such as this one to behave similarly.

Overall, I lean on: 

What is the most minimal / shortest path pubsub infra we could build that would be useful to that usecase and for everyone else?

And the workaround suggested can be implemented for the time being if deemed necessary.
