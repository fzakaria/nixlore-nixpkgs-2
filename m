From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Mon, 10 Jan 2022 11:04:38 +0000
Message-ID: <154154.c1008763485@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#issuecomment-1008763485
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to differentiate this feature from abstractions as those are commonly talked about. Whereas the feature is an abstraction in the sense of creating an indirection, it is not an abstraction in the sense of eliding "irrelevant" aspects, or encapsulating details. Much of the (correct) criticism of abstraction revolves around the latter parts.

> Some abstractions are good. Some aren't.

Yes, and even at the same time. NixOS is great, because it doesn't force you into either one.
For example, you can enable our "abstracted" services, like `services.postgresql`, or define your own, using `systemd.services`.

Similarly, this added interface doesn't require you to avoid `serviceConfig`. You can still define services that way and stay visibly close to an upstream unit file.

On the other hand, when that is not a requirement, you can make use of well-defined, predictable options with consistent searchable documentation.

Consider a backend team developing custom company services on a Nix stack. Hopefully they've picked up on actual DevOps, so they'll have someone on the team who's familiar at least with the relevance of those symbols, etc, but the others should be able to interact easily with the config file as well. For them, a cryptic DSL like systemd's Exec lines only gets in the way.

> When we start adding complex abstractions we make ourselves even more alien to the rest of the gnu/linux ecosystem and their developers.

Good thing this one isn't complex. Not even much of an abstraction; just a sensible format for defining service commands.
I find it hard to imagine that someone would like to express important security properties using otherwise meaningless symbols like `+` or `!`, so it would seem that of instead of alienation, we should see appreciation.

> So I ask: is this abstraction worth it?

In my view, absolutely.

I appreciate you keeping us alert to this.
