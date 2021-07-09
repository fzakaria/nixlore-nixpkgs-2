From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 09 Jul 2021 09:50:21 +0000
Message-ID: <129606.c877062624@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-877062624
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I didn't realise that the mark-broken script marked maintained packages broken, should this be something done manually instead?

We can have discussions about this, but the intention was to only ever run the script when either a) no maintained packages are broken or b) get manually exempt or c) have been broken for 7 days.

In general the idea is to post the highlight report early in the process and mark broken only directly before merge.
The main reason for the report is to alert maintainers early to the fact that their packages are broken. (So I’ve seen you post the report directly before merges. That’s not wrong, but we should be careful with this. Highlighting people to notify them that we are breaking their packages _right now_, is not very useful.)

Again, this process is fresh, if there are arguments to improve on any of this, I am all ears.

PS: In the past hackage2nix threw an error when a maintained package got marked broken. I have silently broken that feature with a recent PR to cabal2nix. But this was accepted on purpose because we want to be able to mark maintained packages broken. We want more packages to be maintained, we have a clear policy how to mark them broken and removing maintainers when their package breaks seems to me to be a) in contradiction to the aim to have more maintainers also b) it seems a bit rude.
