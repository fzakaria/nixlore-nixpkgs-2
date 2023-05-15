From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: 2022-10-13 -> 2023-05-13
Date: Mon, 15 May 2023 08:43:21 +0000
Message-ID: <231752.c1547435731@nixpkgs.nixlore.dev>
In-Reply-To: <231752@nixpkgs.nixlore.dev>
References: <231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231752#issuecomment-1547435731
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make-build-reproducible.patch updates the build.rs to use hardcoded variables for the git rev, build time and repo URL.

Correct.

> update.sh uses the Github API to obtain the latest commit rev and updates the nix expression and make-build-reproducible.patch to reflect the current date and commit rev.

Correct.

> I'm not quite sure what the passthru is doing. Does this automatically run the update.sh script to check for changes?

The point of `passthru.updateScript` is [detailed in the docs](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript). TL;DR: this allows the maintainer and/or @r-ryantm to update the package.

> Is it possible to schedule a daily/weekly run of the update.sh script and create automated PRs if something changed?

This is what @r-ryantm does. However it is unlikely to work for this package due to the `cargoLock.outputHashes` which need manual updating, and aren't easily scriptable in `update.sh` (that I know of).
