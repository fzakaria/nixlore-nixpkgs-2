From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Thu, 17 Aug 2023 21:27:55 +0000
Message-ID: <247475.c1683003978@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1683003978
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to add that the difficult point here is that 2.15 was already broken (ssh with control master didn't work).

Let's maybe define "broken" properly also. SSH with ControlMaster is an optimization for multiplexing SSH connections, this is not something that should be actively preventing from switching your configurations or doing things, though, I agree it create a very annoying behavior and not really fun.

But it is another level of impact, it's not like, e.g. not being able to handle symlinks at all.

> I think your point makes sense when 2.15 is stable and working. The hard thing is that when it's not working so well in the first place, do we risk a bug with a newer version or just leave everyone with the known bug. I think that is why this version was pushed so fast.

This is a fallacy, backporting is a thing, we do it for 23.05 because 23.05 ships 2.13 anyway. I don't want to push more maintenance burden on the Nix core team, obviously, but I try to actively track & pin "world breaking" bugs, e.g. nixos-enter, "no valid substituter" confusing error messages, symlink handling, etc. and we ask for backports for them and they get backported at some point.

I do not think we can do more than this, as @lovesegfault put it, the mechanism where we move from 2.x to 2.(x + 1) to fix bugs is not really sustainable.

So, here what I am reading and understanding from what you are saying, after all this discussion where I reiterated my point, is that you don't care about potentially worse bugs if you can get the bugs you care about to get fixed even if they are not necessarily on the same impact level of the potentially other bugs.

So really, please no, let's not rush things, is ultimately my point. If you want something different while keeping the reasonable guarantees for stability, I'm all ears.
