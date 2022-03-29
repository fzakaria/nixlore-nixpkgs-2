From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Tue, 29 Mar 2022 01:32:42 +0000
Message-ID: <161098.c1081309089@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1081309089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And while your special interest may be in firmware

I would really appreciate it if you would please not mischaracterize me and my viewpoint like this.  I don't eat sausage because I've seen more of the inside of the "sausage factory" than most people here, not because I have an abiding love of pigs or any special interest in tubular meat products.

> The first draft of the RFC was a year ago.

The `sourceProvenance` scheme appeared in [a2ad74](https://github.com/risicle/rfcs/blob/a2ad7439e14839aeb29d78d18af9a77975676997/rfcs/0089-collect-non-source-package-meta.md) four months ago; prior to that the RFC was about a single boolean flag.  I guess I missed the two-month window between that scope-change and the RFC being accepted when I should have spoken up.  That's my failure.

> In other discussions the topic of fonts has come up already.

It took a bit of digging around, but I found the discussion [here](https://github.com/NixOS/rfcs/pull/89).  I use nixpkgs without NixOS, so I don't tend to keep a close eye on what happens outside of the nixpkgs repository.  I was not aware of that discussion when I wrote my earlier comments in this PR.

After reading through that discussion I admit that I am very "late to the game" here.

I think I understand your perspective a little bit better now.  I wish your RFC had been merged at [a60c2f](https://github.com/risicle/rfcs/blob/a60c2f4a516578206dbc2ec2c6abfaee95521b37/rfcs/0089-collect-non-source-package-meta.md) and the font-vs-firmware-vs-bytecode stuff done as a separate RFC.

I will edit my previous comments to put github collapsible-section tags around those comments of mine which could/should have been brought up based on the RFC and its discussion, rather than specifically with the new material in this PR.  I haven't made any other changes to my comments (I don't edit my own comments after other people have replied without calling attention to the fact that I have done so).  I would appreciate it if you would address those points about `sourceProvenance`'s documentation, including the second paragraph of [this](https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1079865075) comment and especially the first paragraph of [this comment](https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1080245839).

I admit that it is too late in the process now for me to ask for changes to the mechanism, but I think it is reasonable for me to push for the documentation of this mechanism to be as explicit as possible, since the documentation is only a month old.  Making the documentation as clear as possible will make it easier to point out problems and justify fixes as a separate RFC or PR.

> there's no relationship between sourceProvenance and license.

Please say this explicitly in the documentation.  At least that way if they turn out to be inextricably intertwined later on, it will be clear there is a problem which should be fixed.

> Things can be fixed and iterated upon.

In theory.  [As I've mentioned elsewhere](https://discourse.nixos.org/t/nixlang-how-do-you-find-all-uses-of-a-declaration/18369/3), it is very hard to refactor code reliably in languages like Javascript and nix which lack statically resolvable identifiers.  These codebases become fragile very quickly, and there is resistance to treewide changes that aren't simple search-and-replace.

I guess the way forward is for this to be merged, and for me to send a separate RFC through the process to address the fact that we now have two completely separate "what kind of software is this" (normal/bytecode/firmware/etc) classifications, neither of which is an extension/superset of the other (ugh).
