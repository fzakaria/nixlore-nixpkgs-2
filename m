From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Mon, 19 Dec 2022 08:28:45 +0000
Message-ID: <204521.c1357276980@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1357276980
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding this PR:

The way the frontend is currently placed in nixpkgs is via the `node-packages.json` which had been suggested in (https://github.com/NixOS/nixpkgs/pull/170953#pullrequestreview-958624013). While this does work quite good and might be the best solution right now in theory, in practice this is really cumbersome. Running the `generate.sh` and `nixpkgs-review` takes more than a workday on my machine ... Not to mention the vast amount of lines of code changes the reviewers get confronted with in those kind of PRs.  Photoprism is evolving fast and I'd like to keep up with it.

I'd love to eject from `node-packages.json` and rather use something like `node2nix` instead (haven't dug into the details yet). Sure, this would mean that nixpkgs lines of code would grow a lot more (compared to the current approach). But it would be a whole lot more maintain- and reviewable.

What do you think about this?
