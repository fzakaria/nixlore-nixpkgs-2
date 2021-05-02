From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Sun, 02 May 2021 18:56:46 +0000
Message-ID: <112823.c830854944@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-830854944
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir by "feature" do you mean booting from a fresh root partition? This seems to be growing in popularity & has a number of blog posts written about at this point, so I assumed it was, implicitly

Yes. Also booting NixOS on a fresh partition works. It just doesn't behave as expected in the case that `/var/lib/nixos` (an implementation detail of NixOS) is on a different partition. In this case something that is an implementation detail has leaked into the users configuration.
From my current perspective it is a bug in `nix-community/impermanence` that should be fixed there. If you mutate the systems mount table in a way that isn't intended you are basically on your own.

*But* since it is very likely that most/all of NixOS users (and certainly me) can relate to the desire of having an as pure as possible system we can and **should also add a fix to NixOS**.

I am not yet decided if, from NixOS perspective, it is fair to assume that `/var/lib` is sufficient. it is kind of a philosophical conversation to have.

My initial hesitation comes due to the chance of "feature creep" in NixOS. We should only carry "features" that we actually know are there and that are reassured to be working by having them tested in some way or another.

The proper fix for this is probably checking if `/var/lib/nixos` has a mountpoint and only then requiring it for system boot. This is essential the same fix as the one you proposed but makes that very case specific. It opens the opportunity to properly document that case and also ensures that systems (without that change) don't carry those modifications. In this case it is basically bike shedding about which fix to use but if this were to be a larger fix I'd bring up the same argument and approach.


tl;dr: Your fix is fine and I am not opposed to it. It would just be better if we wouldn't have to care about implementation details leaking and/or if we could programmatically enforce that this doesn't happen again (with another path).
