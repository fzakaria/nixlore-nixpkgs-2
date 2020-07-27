From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 27 Jul 2020 15:28:14 +0000
Message-ID: <93883.c664465517@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-664465517
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to split that out, it may resolve the current breakage with `lgpr` (although it would then break building `posterior`). Fixing the `StanHeaders` build failure is important because many packages depend on it.

I think I agree regarding freezing commit and sha256 for the github packages (instead of refreshing each time DESCRIPTION has a version bump). This logic could be separated to another script. Alternatively, since `generate-r-packages.R` doesn't delete old entries in e.g. `github-packages.nix`, we could make it so the list of packages to add or version bump needs to be passed explicitly on the command line (I think I like this idea best).

As for generalizing to other sources of git packages, some of the logic is github specific. For example downloading the raw DESCRIPTION file without cloning the repo is likely github (possibly gitlab) exclusive.

Addendum: This doesn't stop us from generalizing, since we're running `nix-prefetch-git` we have the DESCRIPTION file locally, so we could presumably use that copy, but we'd have to parse the store path out of the `nix-prefetch-git` verbose output. But this may be better saved for the next iteration.
