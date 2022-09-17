From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Sat, 17 Sep 2022 20:37:55 +0000
Message-ID: <191354.c1250137044@nixpkgs.nixlore.dev>
In-Reply-To: <191354@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#issuecomment-1250137044
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The force-push I just made takes this in another direction, but I want to document a little of the ground covered just in case the record is useful later. Feel free to skip this comment and just read the next one :)

> I think the better solution here would be to just have a default `passthru.updateScript` that knows how to handle the `outputHash` from the resholve derivations.

I got similar advice from @ryantm, so I spent a few hours banging my head against this with nothing to show for it. Unless I'm missing one or more things (likely, since the documentation here seems to be vaporware :) the majority of all update scripts I can find as examples are extremely idiomatic to the source/release infrastructure of individual packages. 

I've tried using the most-generic updaters I've been able to find: `genericUpdater` and `nix-update-script`.  I haven't been able to get anything that would just work for downstream users of `resholve.mkDerivation` (the former because it looks like every instance would require per-package customization to use, the latter for exactly the same kind of `src`-finding trouble.)

Again assuming I'm not missing something, the updateScript approach feels ~right for individual packages, and like a minefield for a builder (unless/until we build something universal, canonical, and well-documented within Nixpkgs that can help cope with edge-case builders).
