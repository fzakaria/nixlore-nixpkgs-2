From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Wed, 05 Apr 2023 08:44:59 +0000
Message-ID: <224366.c1497133870@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1497133870
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understood the suggestion to use the `anki --syncserver` version, and I generally would want to use it too...

But, unfortunately, we have two constraints:

1. The existing nixos module was built with the community one, so it uses a sqlite database, allows user management, etc
2. We have one user of the module who prefers not to use the `anki --syncserver` version, and no other real data-points to work from

Because of those two factors, I think it's a harder sell to switch to `anki --syncserver` for the nixos module.

> I politely disagree. I want to reiterate that I'm not using this package anymore but I'm sure other people are and introducing a breaking change because one person "finds it better" isn't a strong argument.

I think our realistic options for people using the python version of this module at this point are:

1. Leave them running an ancient anki-syncserver version effectively forever
2. Delete the module (which will happen with 1 eventually too)
3. Switch the module to the rust version, which is kinda-sorta backwards compatible
4. Switch to the module `anki --syncserver`, which is less backwards compatible
5. Delete the module, introduce either 3 or 4 (or both) as a new module with even less expectation of even sorta backwards compatibility

I think the most compelling options are 2, 3, and 5. I see 5 as just a better version of 4, since 4 seems like it's a breaking-enough change it really does merit a new module.

It sounds like you're suggesting 4, or perhaps 5, as the ideal option, right?

I can understand that opinion, especially since upstream anki pretty much [requests us to prefer the official syncserver](https://docs.ankiweb.net/sync-server.html) in their docs ("[third party syncservers] are not recommended").

... but a preference from an actual user of the module to me seems like a stronger argument than even the upstream recommendation.

I think the difference in our opinion is in weighing the cost of a new package in nixpkgs, upstream recommendations, and our meager amount of user preference data we have. Are there other factors that make 4 or 5 more compelling to you?
