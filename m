From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Wed, 16 Feb 2022 10:42:53 +0000
Message-ID: <160155.c1041350882@nixpkgs.nixlore.dev>
In-Reply-To: <160155@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#issuecomment-1041350882
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can't review (yet), but still: thanks a lot, @Etjean! To my eye, that looks great. I also ran
> Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

and everything is fine, so feel free to check the box in the PR description.

One question, though: you consistently only have `propagatedBuildInputs` and no `buildInputs`. Especially for `aesara`, the list of `propagatedBuildInputs` is quite long. Are you sure that some of those dependencies shouldn't rather go into `buildInputs`, meaning that they are build dependencies only and not runtime dependencies? That would result in a slimmer "runtime closure" (if that's even correct Nix vocabulary).
