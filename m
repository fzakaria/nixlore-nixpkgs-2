From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lambdabot: apply upstream patches for GHC 9.0.2 support
Date: Tue, 22 Mar 2022 15:04:05 +0000
Message-ID: <165014.c1075296184@nixpkgs.nixlore.dev>
In-Reply-To: <165014@nixpkgs.nixlore.dev>
References: <165014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165014#issuecomment-1075296184
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed for dice.

For misfortune the PR is based on master which has a few more commits than the latest hackage release, and the patch doesn't apply cleanly. We would need to fetch two more commits from master for the patch to apply. I also can't just `excludes = [ "misfortune.cabal" ]` because the patch *adds* a dependency to the cabal file.

For lambdabot, what you suggest doesn't seem possible because the `includes` logic happens [*after*](https://github.com/NixOS/nixpkgs/blob/29a988f9781aa746d5afa4a4d3029e22490bb757/pkgs/build-support/fetchpatch/default.nix#L53) the `stripLen` logic for some reason. Unless we make our own `fetchpatch` with `fetchurl` + `runCommand`.

Note that in both cases (misfortune and lambdabot), the only commits on top of the latest release are adjustments to CI, documentation or cabal files, so maybe we could fetch the source from the PR as I did initially and keep the version as-is since there are no code changes.
