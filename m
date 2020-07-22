From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Wed, 22 Jul 2020 19:55:00 +0000
Message-ID: <89453.c662663264@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-662663264
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! First off, I don’t know much about the go ecosystem, so I don’t have anything to say either way on whether this change should be merged or not. I am, however, worried about the direction this discussion is going in.

@c00w, thank you very much for your pull request. We all appreciate the time you’ve taken to help make Nixpkgs better.

If I understand correctly, @zowoq expressed intention to merge this PR once certain things happened, and then once those things happened, found another thing that concerned them and brought that up rather than merge the PR. Because of this you’ve been feeling worried that even if you go through the work to figure out why this change doesn’t work the remaining two packages, it still won’t be merged.

I’m afraid I can’t really say anything to assure you it will be, because this sort of thing does happen, and there’s not very much any of us can do about it. Committers have to use their best judgement when deciding whether to merge things, and sometimes something just comes up that wasn’t anticipated before when somebody is giving something what was supposed to be a final look over. We can express our intentions to accept a contribution at a certain point, but can’t guarantee it. Even if something we just noticed has been the case since the start of the PR, it’s sometimes the case that, as humans, we didn’t notice it until it was too late.

You might be thinking “what harm does merging this do, even if it’s incomplete?” One reason it might not be worth doing is that because it wouldn’t replace the existing way of doing things, merging it would increase the complexity of Go packaging in general. This could make it harder to understand existing go packages (one more thing to learn), harder to add new packages (should I use this thing or not? Some packages do it this way, and some another. Why is that?), etc. Another reason is that often, once a feature has been merged, authors don’t come back to resolve problems with it. (I’ve certainly been guilty of this before.) This means that features have to be evaluated based on the current implementation, rather than taking into account potential future improvements. It can also mean that reviewers push back a bit more against things that don’t seem to be complete than they might otherwise need to, because it’s quite likely to be the only time somebody is ever going to be willing to work on the feature. Sometimes, this sort of pushback is justified, and sometimes it isn’t.

You might feel that the advantages outweigh the disadvantages here, but it’s not unreasonable for somebody else to balance those needs differently. In general, I don’t think that expecting a feature to work consistently before accepting it is uncommon in open source software projects — sometimes the feature is compelling enough that it’s worth accepting anyway, and sometimes it isn’t. That is a judgement call that people have to make.

Addressing some specific points you made:

> You have a massive power differential over someone without commit powers[…] It also shows a pretty stark lack of empathy for packagers who have been asking for this for months

This is one of the hard things about being a committer to large project, and is something that committers absolutely should keep in mind at all times. It’s also something that, in my opinion, we try to take into account as a project — for example, we try to reduce this power differential is by making many contributors committers, and trying to do so relatively quickly in response to repeated good contributions to Nixpkgs.

Is there something specific you believe has happened that was an abuse of this power? I don’t think asking for changes based on a newly-identified issue is one, based on what I’ve seen here. Similarly, I don’t think it’s unempathetic.

> I personally am also feeling massively frustrated, to the point where a) I'm working on tooling to maintain a hard fork of nixos, and b) seriously considered not upstreaming improvements to nix for fear that you would review them.

Talking about being frustrated is fine, but I don’t think it’s okay to threaten a fork while trying to get a change accepted. You’re very welcome to fork Nixpkgs, but threatening to isn’t going to help in any way. In fact I think it’s probably going to make people reading this less sympathetic to your situation.

***

Sorry for the wall of text here. I want you to know that while I don’t think anybody has really done anything wrong here, I understand how frustrating this experience has been to you, and that that frustration is legitimate.

I do wonder if there’s anything we could do to move this along even if there are outstanding issues. For example, I haven’t seen any issues raised in regards to the addition of the “vend” package, so I’d be happy to cherry-pick that commit if you’d like. Then there’s one less thing to worry about here.

It might also be a good idea to just take a step back or take a break here, and let yourself calm down a bit. I have to do this myself sometimes. If you decide this has gone on long enough and you don’t want to deal with it any more, it might be better to just walk away.
