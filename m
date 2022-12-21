From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Wed, 21 Dec 2022 03:05:04 +0000
Message-ID: <206949.c1360793220@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1360793220
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My next concern would be using the full egg repository instead of `fetchegg`.  Won't this cause all the egg derivations to change any time any one of them is updated?  It seems like we could get the same end result by writing out `fetchegg` derivations for everything.

And if we do that, we end up with almost the same thing that's in there now except with all of the eggs instead of just the ones in eggs.scm.

Perhaps we should just remove eggs.scm and replace it with an update script which runs `egg2nix` on all the eggs?  That would also avoid breaking projects outside of nixpkgs that use egg2nix/fetchegg.
